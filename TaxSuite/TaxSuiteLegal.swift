import SwiftUI

enum TaxSuiteLegal {
    static let marketingURL = URL(string: "https://www.givetex.org/apps/taxsuite/")!
    static let supportURL = URL(string: "https://www.givetex.org/apps/taxsuite/support/")!
    static let privacyPolicyURL = URL(string: "https://www.givetex.org/apps/taxsuite/privacy/")!
    static let termsOfUseURL = URL(string: "https://www.apple.com/legal/internet-services/itunes/dev/stdeula/")!

    static let taxDisclaimer = "表示される税額・手取りは、入力した売上・経費と設定した推定税率による参考値です。記帳の補助を目的としており、税理士などによる税務アドバイスや確定申告の判断の代わりにはなりません。"
}

struct TaxDisclaimerNote: View {
    var body: some View {
        Text(TaxSuiteLegal.taxDisclaimer)
            .font(.caption2)
            .foregroundColor(.secondary)
            .multilineTextAlignment(.leading)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
