# TaxSuite — App Store 提出メタデータ

バージョン: 1.0  
Bundle ID: `com.fumiakiMogi777.TaxSuite`  
SKU 候補: `taxsuite-ios-1-0`  
カテゴリ: ファイナンス（プライマリ） / ビジネス（セカンダリ）  
価格: 無料（App 内課金あり）  
対応: iPhone / iPad、iOS 17.0 以降

---

## 日本語（メイン）

### 名前（30文字以内）
TaxSuite

### サブタイトル（30文字以内）
経費と手取りをかんたん記録

### プロモーションテキスト（170文字以内）
フリーランス・個人事業主向けの経費管理アプリ。売上と経費を入れるだけで、推定税額と手取りの目安がわかります。計算結果は記帳の参考用で、税務アドバイスではありません。

### キーワード（100文字以内・カンマ区切り）
経費,確定申告,フリーランス,個人事業主,レシート,帳簿,青色申告,会計,税金,手取り,記帳

### 説明

TaxSuite は、フリーランス・個人事業主のための経費・売上管理アプリです。日々の支払いをすばやく記録し、カレンダーやグラフで支出の傾向を確認できます。

【主な機能】
・経費と売上をかんたん入力
・今月の売上、経費、推定税額、推定手取りをダッシュボードで確認
・カレンダーのヒートマップで日々の支出を把握
・カテゴリ別・プロジェクト別の分析グラフ
・よく使う経費のショートカット登録
・ホーム画面 / ロック画面ウィジェットから経費を即時追加
・固定費の自動記録
・場所に到着したときの経費リマインダー（任意）
・CSV 書き出し（標準 / freee / マネーフォワード形式）
・Google アカウント連携による Gmail 下書き作成（任意）
・税の知識ミニ辞典

【TaxSuite Pro（買い切り）】
・カメラでレシートをスキャンし、金額や日付を読み取って登録
・画面上部の広告を非表示

【大切なご注意】
アプリ内の税額・手取りは、入力した売上・経費と設定した推定税率による参考値です。記帳の補助を目的としており、税理士などによる税務アドバイスや確定申告の判断の代わりにはなりません。最終的な申告内容は、ご自身または税理士などの専門家にご確認ください。

【プライバシー】
経費・売上データとレシート画像は端末内に保存されます。位置情報は場所リマインダーのために端末上で処理されます。Google 連携と広告表示は、それぞれの機能を使う場合にのみ関係します。詳細はプライバシーポリシーをご覧ください。

無料版では画面上部に広告が表示されます。広告非表示とレシートスキャンは TaxSuite Pro の機能です。

### サポート URL
https://www.givetex.org/apps/taxsuite/support/

### マーケティング URL
https://www.givetex.org/apps/taxsuite/

### プライバシーポリシー URL
https://www.givetex.org/apps/taxsuite/privacy/

### 著作権
2026 GiveTex

---

## English（補助）

### Name
TaxSuite

### Subtitle
Expense and take-home tracker

### Promotional Text
Track freelance expenses, estimate tax, and see take-home pay at a glance. Figures are bookkeeping references, not tax advice.

### Keywords
expense,tax,freelance,receipt,bookkeeping,invoice,budget,japan,tracker

### Description

TaxSuite helps freelancers and sole proprietors record expenses and income, review spending on a calendar, and estimate tax and take-home pay.

Key features:
- Fast expense and income entry
- Dashboard with monthly revenue, expenses, estimated tax, and estimated take-home pay
- Calendar heatmap and category / project charts
- Home Screen and Lock Screen widgets
- Recurring expenses and optional location reminders
- CSV export
- Optional Google sign-in for Gmail drafts
- Tax glossary

TaxSuite Pro (one-time purchase) unlocks receipt scanning and removes ads.

Important: Tax and take-home figures are estimates for bookkeeping assistance only. They are not certified tax advice and do not replace a tax professional.

### Support URL
https://www.givetex.org/apps/taxsuite/support/

### Privacy Policy URL
https://www.givetex.org/apps/taxsuite/privacy/

---

## App 内課金

| 項目 | 値 |
| --- | --- |
| 参照名 | TaxSuite Pro |
| 製品 ID | `com.fumiakiMogi777.TaxSuite.pro` |
| 種類 | 非消耗型（買い切り） |
| 内容 | レシートスキャン、広告非表示 |
| 復元 | 設定画面および Pro 画面の「購入を復元」 |

審査用メモ: サンドボックスアカウントで Pro を購入し、カメラ許可後にレシートスキャンを確認できます。購入の復元も同じ画面から実行できます。

---

## App Privacy チェックリスト

トラッキング: なし（ATT ダイアログは出しません。IDFA は使いません）

収集するデータ:

| データ | 用途 | ユーザーに紐づく | トラッキング |
| --- | --- | --- | --- |
| メールアドレス（Google 連携時のみ） | App の機能 | はい | いいえ |
| 名前（Google 連携時のみ） | App の機能 | はい | いいえ |
| おおまかな位置情報（AdMob） | 第三者広告 / 分析 | いいえ | いいえ |
| デバイス ID（AdMob） | 第三者広告 / 分析 / App の機能 | いいえ | いいえ |
| 製品の操作（AdMob） | 第三者広告 / 分析 | いいえ | いいえ |
| 広告データ（AdMob） | 第三者広告 / 分析 | いいえ | いいえ |
| クラッシュ / パフォーマンス / その他の診断 | 分析 / App の機能 | いいえ | いいえ |

端末内のみで扱い、開発者サーバーへ送らないもの:
- 経費・売上の記録
- レシート画像
- 場所リマインダー用の位置情報
- 推定税率などの設定値

Required Reason API:
- UserDefaults: `CA92.1`（アプリ自身の設定）、`1C8F.1`（App Group 経由のウィジェット共有）

暗号化:
- `ITSAppUsesNonExemptEncryption` = `NO`（HTTPS など免除対象のみ）

権限の用途説明:
- カメラ: レシートスキャン
- 位置情報（使用中 / 常に）: 場所リマインダー
- 写真ライブラリ: 未使用（カメラ撮影のみ）

---

## App Review メモ（審査担当者向け）

TaxSuite は経費・売上の記帳補助アプリです。表示する税額と手取りは参考値であり、税務アドバイスではありません。この注意書きはダッシュボード、設定、辞典、レポート画面に表示しています。

ログインは不要です。起動後すぐに経費を追加できます。

確認手順の例:
1. オンボーディングを完了する（カメラ許可は任意。レシートスキャンを試す場合は許可）
2. ホームで経費または売上を追加する
3. ダッシュボードの推定税額・推定手取りと、その下の参考値である旨の注記を確認する
4. 設定 → サポート / プライバシーポリシー が次の URL を開くことを確認する
   - https://www.givetex.org/apps/taxsuite/support/
   - https://www.givetex.org/apps/taxsuite/privacy/
5. 設定 → TaxSuite Pro で買い切り課金画面、利用規約、プライバシーポリシー、「購入を復元」を確認する
6. Google 連携は任意です。未ログインでも主要機能は使えます
7. 場所リマインダーは任意です。位置情報の「常に許可」はバックグラウンド到着通知のためです

連絡先: https://www.givetex.org/apps/taxsuite/support/

デモアカウント: 不要

---

## 年齢制限の目安

4+ 想定。制限付きコンテンツ、ギャンブル、無制限の Web アクセスはありません。広告は AdMob の標準バナーです。

---

## スクリーンショット案

1. ダッシュボード（推定手取りと参考値の注記）
2. 経費入力
3. カレンダー
4. 分析グラフ
5. レシートスキャン（Pro）
6. ウィジェット
7. 設定のサポート / プライバシー

iPhone 6.7 インチと、iPad を配信する場合は 13 インチを用意してください。
