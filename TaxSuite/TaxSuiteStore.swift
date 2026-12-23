import StoreKit
import Foundation

/// StoreKit 2 を使った Pro（非消耗型・買い切り）の購入管理シングルトン。
/// @Observable により購入状態が変化すると自動的に UI が再描画される。
///
/// Pro かどうかは `isPro` だけを見ること。
/// 購入状態は App Store の Transaction.currentEntitlements からだけ決まり、
/// アプリ内のスイッチで書き換えることはできない（リリースビルド）。
@Observable
final class TaxSuiteStore {
    static let shared = TaxSuiteStore()

    // App Store Connect で設定するプロダクト ID（非消耗型）
    static let proProductID = "com.fumiakiMogi777.TaxSuite.pro"

    /// 起動直後に広告がちらつかないよう、前回確認した購入状態を一時的に使うためのキャッシュ。
    /// 起動時に必ず currentEntitlements で上書きされる（ここから Pro をオンにする手段はない）。
    private static let purchasedCacheKey = "taxSuiteProPurchasedCache"
    /// 旧バージョンの「テスト用 Pro」スイッチが保存していたキー。起動時に消す。
    private static let legacyToggleKey = "isTaxSuiteProEnabled"

    private(set) var proProduct: Product?
    private(set) var isPurchased: Bool
    private(set) var isLoading = false
    private(set) var isLoadingProducts = false
    private(set) var purchaseError: String?
    /// 承認待ち（ファミリー共有の「承認と購入のリクエスト」など）のときに出す案内
    private(set) var pendingMessage: String?
    /// 復元を押した結果の案内（購入履歴が見つからなかった場合など）
    private(set) var restoreMessage: String?

#if DEBUG
    /// 開発中の動作確認用。DEBUG ビルドでだけ存在し、App Store に出すビルドには含まれない。
    private(set) var debugForcePro: Bool = UserDefaults.standard.bool(forKey: "debugForceTaxSuitePro")

    func setDebugForcePro(_ value: Bool) {
        debugForcePro = value
        UserDefaults.standard.set(value, forKey: "debugForceTaxSuitePro")
    }
#endif

    /// アプリ全体で Pro 機能を開放してよいか。
    var isPro: Bool {
#if DEBUG
        return isPurchased || debugForcePro
#else
        return isPurchased
#endif
    }

    @ObservationIgnored private var updateListenerTask: Task<Void, Never>?

    private init() {
        UserDefaults.standard.removeObject(forKey: TaxSuiteStore.legacyToggleKey)
        isPurchased = UserDefaults.standard.bool(forKey: TaxSuiteStore.purchasedCacheKey)
        updateListenerTask = listenForTransactions()
        Task {
            await loadProducts()
            await refreshPurchaseStatus()
        }
    }

    // MARK: - Public API

    func purchase() async {
        guard !isPurchased, !isLoading else { return }
        if proProduct == nil {
            await loadProducts()
        }
        guard let product = proProduct else {
            purchaseError = "商品情報を読み込めませんでした。通信状況を確認して、もう一度お試しください。"
            return
        }
        isLoading = true
        purchaseError = nil
        pendingMessage = nil
        restoreMessage = nil
        defer { isLoading = false }

        do {
            let result = try await product.purchase()
            switch result {
            case .success(let verification):
                let transaction = try checkVerified(verification)
                await transaction.finish()
                await refreshPurchaseStatus()
            case .userCancelled:
                break
            case .pending:
                pendingMessage = "購入は承認待ちです。承認されると自動で Pro が有効になります。"
            @unknown default:
                break
            }
        } catch {
            purchaseError = error.localizedDescription
        }
    }

    func restore() async {
        guard !isLoading else { return }
        isLoading = true
        purchaseError = nil
        pendingMessage = nil
        restoreMessage = nil
        defer { isLoading = false }
        do {
            try await AppStore.sync()
            await refreshPurchaseStatus()
            restoreMessage = isPurchased
                ? "購入を復元しました。Pro が有効になりました。"
                : "この Apple ID で購入された TaxSuite Pro は見つかりませんでした。"
        } catch StoreKitError.userCancelled {
            // サインイン画面などでキャンセルされた場合は何も出さない
        } catch {
            purchaseError = error.localizedDescription
        }
    }

    /// 商品情報（価格など）を App Store から読み込む。購入画面の「再読み込み」からも呼ぶ。
    func loadProducts() async {
        guard !isLoadingProducts else { return }
        isLoadingProducts = true
        defer { isLoadingProducts = false }
        do {
            let products = try await Product.products(for: [TaxSuiteStore.proProductID])
            proProduct = products.first
        } catch {
            // 通信エラーなど。購入画面で「再読み込み」を出す
        }
    }

    func refreshPurchaseStatus() async {
        var purchased = false
        for await result in Transaction.currentEntitlements {
            if case .verified(let tx) = result,
               tx.productID == TaxSuiteStore.proProductID,
               tx.revocationDate == nil {
                purchased = true
                break
            }
        }
        isPurchased = purchased
        UserDefaults.standard.set(purchased, forKey: TaxSuiteStore.purchasedCacheKey)
    }

    func clearMessages() {
        purchaseError = nil
        pendingMessage = nil
        restoreMessage = nil
    }

    // MARK: - Private

    /// 承認待ちだった購入・返金・他の端末での購入などを受け取る
    private func listenForTransactions() -> Task<Void, Never> {
        Task.detached { [weak self] in
            for await result in Transaction.updates {
                if case .verified(let transaction) = result {
                    await transaction.finish()
                }
                guard let self else { return }
                await self.refreshPurchaseStatus()
                await self.clearPendingMessage()
            }
        }
    }

    private func clearPendingMessage() {
        pendingMessage = nil
    }

    private func checkVerified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .unverified(_, let error):
            throw error
        case .verified(let safe):
            return safe
        }
    }
}
