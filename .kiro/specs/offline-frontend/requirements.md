# Requirements Document

## Introduction
本仕様は、aL1sCTFフロントエンドのUI/画面のみを定義する。外部連携やデータ取得などの非UI処理は別仕様で扱い、後続フェーズで実装することを前提とする。フロントエンドはStatic出力で完結し、Arweaveなどの静的ホスティングで配布できることを目標とする。

## Requirements

### Requirement 1: Static出力での配布
**Objective:** As a 運営者, I want Static出力のみでUIを配布できる, so that サーバーを前提にせず配布できる

#### Acceptance Criteria
1. The aL1sCTFフロントエンド shall 静的ファイルとして配布可能であること
2. When Arweaveまたは同等の静的ホスティングで提供される, the aL1sCTFフロントエンド shall サーバー処理なしで画面を表示すること
3. The aL1sCTFフロントエンド shall データ取得を前提としない画面構成であること

### Requirement 2: UIのみの実装範囲
**Objective:** As a 運営者, I want UI/画面の実装に限定する, so that 後続フェーズの外部連携と切り分けられる

#### Acceptance Criteria
1. The aL1sCTFフロントエンド shall 外部連携やデータ取得の処理を実装しないこと
2. The aL1sCTFフロントエンド shall フラグ提出やスコア更新などの外部送信を実行しないこと
3. When 参加者がデータ送信に相当する操作を行う, the aL1sCTFフロントエンド shall UI上の入力のみを許可し送信は行わないこと

### Requirement 3: 参加者向け画面の提供
**Objective:** As a 参加者, I want CTFに必要な情報を閲覧できる, so that 競技状況を理解できる

#### Acceptance Criteria
1. The aL1sCTFフロントエンド shall スコア表示画面を提供すること
2. The aL1sCTFフロントエンド shall 問題一覧と詳細の閲覧画面を提供すること
3. The aL1sCTFフロントエンド shall フラグ入力のための画面を提供すること
4. When ユーザーがナビゲーションを選択する, the aL1sCTFフロントエンド shall 対応する画面へ遷移すること

### Requirement 4: サイドバー構成
**Objective:** As a 参加者, I want サイドバーから主要画面と状態を把握できる, so that 迷わず操作できる

#### Acceptance Criteria
1. The aL1sCTFフロントエンド shall サイドバー上部にCTFロゴとタイトルと開始・終了までの時間を表示すること
2. The aL1sCTFフロントエンド shall サイドバー下部に現在の接続アカウント情報を表示すること
3. The aL1sCTFフロントエンド shall サイドバーのメニュー項目としてHome/Challenges/Leaderboardを上から順に表示すること
4. The aL1sCTFフロントエンド shall 各メニュー項目にHugeiconsのアイコンを表示すること
5. When 接続アカウントが存在しない, the aL1sCTFフロントエンド shall グレーの円形Identiconと「Connect Wallet」を表示すること
6. When 接続アカウントが存在する, the aL1sCTFフロントエンド shall 円形IdenticonとSuiアドレスを表示すること
7. The aL1sCTFフロントエンド shall CTFロゴを角丸の正方形として表示すること
8. The aL1sCTFフロントエンド shall CTFタイトルの下に開始・終了までの時間をタイトルより小さい文字で表示すること
9. When 開始までの時間を表示する, the aL1sCTFフロントエンド shall 「Until the start: 4d 7h」の形式で表示すること
10. When 終了までの時間を表示する, the aL1sCTFフロントエンド shall 「Until the end: 5h 23m」の形式で表示すること
11. The aL1sCTFフロントエンド shall Day(d)/Hour(h)/Minute(m)/Second(s)の4単位から上位2単位のみを選択して残り時間を表示すること

### Requirement 5: ビジュアルデザイン
**Objective:** As a 参加者, I want 視認性の高い配色とタイポグラフィでUIを利用できる, so that 情報を素早く理解できる

#### Acceptance Criteria
1. The aL1sCTFフロントエンド shall Slate基調のカラースキームにネオンブルーのアクセントを組み合わせること
2. The aL1sCTFフロントエンド shall Tailwind CSSのカラーパレットを前提とした色指定を行うこと
3. When カーソルがボタンに触れる, the aL1sCTFフロントエンド shall 枠線をネオンカラーで発光させること
4. The aL1sCTFフロントエンド shall 主要フォントにOutfitを使用すること
5. The aL1sCTFフロントエンド shall 等幅フォントにJetBrains Monoを使用すること

### Requirement 6: Home画面
**Objective:** As a 参加者, I want CTFの概要をホームで確認できる, so that イベントの基本情報を把握できる

#### Acceptance Criteria
1. The aL1sCTFフロントエンド shall `/` にHome画面を配置すること
2. The aL1sCTFフロントエンド shall Home画面上部にバナー画像を表示すること
3. The aL1sCTFフロントエンド shall バナー画像の下にCTFタイトルと主催アドレスと開催日時を表示すること
4. The aL1sCTFフロントエンド shall CTFタイトルの文字サイズをBY/DATEより大きくすること
5. The aL1sCTFフロントエンド shall BY/DATEを「BY: <主催のSuiアドレス>」「DATE: <開始時刻> - <終了時刻> <タイムゾーン>」の形式で表示すること
6. The aL1sCTFフロントエンド shall 開催概要テキストをバナーと基本情報の下に表示すること

### Requirement 7: Challenges画面
**Objective:** As a 参加者, I want 問題を検索して詳細を確認できる, so that 取り組む問題を選べる

#### Acceptance Criteria
1. The aL1sCTFフロントエンド shall `/challenges` にChallenges画面を配置すること
2. The aL1sCTFフロントエンド shall Challenges画面の上部に検索欄を表示すること
3. When 参加者が検索キーワードを入力する, the aL1sCTFフロントエンド shall 表示中の問題カードをキーワードで絞り込むこと
4. The aL1sCTFフロントエンド shall 問題をカード形式で表示すること
5. The aL1sCTFフロントエンド shall 問題カードの上部にタイトルを表示すること
6. The aL1sCTFフロントエンド shall 問題カードのタイトル下に「Author: <Suiアドレス>」を表示すること
7. The aL1sCTFフロントエンド shall 問題カードの右下にタグを表示すること
8. When 参加者が問題カードを選択する, the aL1sCTFフロントエンド shall 問題詳細のモーダルを表示すること
9. The aL1sCTFフロントエンド shall 問題詳細モーダルの左上にタイトルを表示すること
10. The aL1sCTFフロントエンド shall 問題詳細モーダルのタイトル下に「Author: <Suiアドレス>」を表示すること
11. The aL1sCTFフロントエンド shall 問題詳細モーダルに問題概要の枠を表示すること
12. The aL1sCTFフロントエンド shall 問題詳細モーダルの問題概要枠内に説明文を表示すること
13. The aL1sCTFフロントエンド shall 問題詳細モーダルの最下部にフラグ入力欄と「Submit」ボタンを表示すること
14. The aL1sCTFフロントエンド shall 問題詳細モーダルの右上に閉じるボタン（バツマーク）を表示すること

### Requirement 8: Leaderboard画面
**Objective:** As a 参加者, I want 上位スコアを一覧で確認できる, so that 自分の順位感を把握できる

#### Acceptance Criteria
1. The aL1sCTFフロントエンド shall `/leaderboard` にLeaderboard画面を配置すること
2. The aL1sCTFフロントエンド shall Leaderboard画面にテーブル形式で一覧を表示すること
3. The aL1sCTFフロントエンド shall テーブルのカラムを左から順位/ユーザーアドレス/スコアの順で表示すること
4. The aL1sCTFフロントエンド shall ユーザーアドレスの左隣にIdenticonを表示すること
