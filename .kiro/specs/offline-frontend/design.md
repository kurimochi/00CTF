# Technical Design Document

## Overview
本設計は、aL1sCTFのUIのみを提供するStaticフロントエンドを定義する。外部連携やデータ取得を含まないため、画面は静的データで構成し、Arweaveなどの静的ホスティングから配布できる構成を前提とする。
対象ユーザーはCTF参加者であり、Home/Challenges/Leaderboardの基本画面をサイドバーから遷移しつつ閲覧できる体験を提供する。ネオンブルーアクセントのSlate基調、Outfit/JetBrains Monoのタイポグラフィを必須要件として扱う。

### Goals
- Static出力で配布可能なUIを提供する
- サイドバーを中心としたナビゲーション体験を固定化する
- Home/Challenges/Leaderboardの要件をUIのみで満たす

### Non-Goals
- 外部連携（データ取得、フラグ送信、ウォレット接続）の実装
- バックエンド/APIの設計
- 動的データ更新やリアルタイム同期

## Requirements Traceability

| Requirement | Summary | Components | Interfaces | Flows |
|-------------|---------|------------|------------|-------|
| 1.1, 1.2, 1.3 | Static配布とサーバー不要の表示 | AppShellLayout, StaticContentStore | StaticContentStore | N/A |
| 2.1, 2.2, 2.3 | UIのみで外部連携を持たない | ChallengesModal, StaticContentStore | UI State | N/A |
| 3.1, 3.2, 3.3, 3.4 | 主要画面とナビゲーション | SidebarNav, HomePage, ChallengesPage, LeaderboardPage | UI State | N/A |
| 4.1, 4.2, 4.3, 4.4, 4.5, 4.6, 4.7, 4.8, 4.9, 4.10, 4.11 | サイドバー構成と時間表記 | Sidebar, SidebarHeader, SidebarAccount, TimeRemainingFormatter | TimeRemainingFormatter | N/A |
| 5.1, 5.2, 5.3, 5.4, 5.5 | 配色/タイポグラフィ | ThemeTokens, AppShellLayout | ThemeTokens | N/A |
| 6.1, 6.2, 6.3, 6.4, 6.5, 6.6 | Home画面の構成 | HomePage | StaticContentStore | N/A |
| 7.1, 7.2, 7.3, 7.4, 7.5, 7.6, 7.7, 7.8, 7.9, 7.10, 7.11, 7.12, 7.13, 7.14 | Challenges画面とモーダル | ChallengesPage, ChallengeCard, ChallengesModal | UI State | N/A |
| 8.1, 8.2, 8.3, 8.4 | Leaderboard画面 | LeaderboardPage, LeaderboardTable | StaticContentStore | N/A |

## Architecture

### Existing Architecture Analysis
- App Router規約に従い`/frontend/app`配下にページを追加する。
- ルートレイアウトで全体テーマとフォントを一元管理する。
- UIは静的配布を前提とし、外部サービス境界は本設計の範囲外とする。

### Architecture Pattern & Boundary Map

```mermaid
graph TB
  User --> Browser
  Browser --> StaticHost
  StaticHost --> AppShell
  subgraph Frontend
    AppShell --> Sidebar
    AppShell --> PageRouter
    PageRouter --> HomePage
    PageRouter --> ChallengesPage
    PageRouter --> LeaderboardPage
    ChallengesPage --> ChallengeModal
    ChallengesPage --> ChallengeList
    ChallengesPage --> SearchBar
    LeaderboardPage --> LeaderboardTable
  end
  AppShell --> StaticContent
```

**Architecture Integration**:
- Selected pattern: App Router + サイドバー常設レイアウト
- Domain/feature boundaries: ページ単位のUIと静的データモデルを分離
- Existing patterns preserved: `/frontend/app`配下のページ構成、TailwindベースのUI
- New components rationale: Sidebar常設とページUIを切り分けるため
- Steering compliance: Static + CSR前提、Bun環境、Tailwind指向

### Technology Stack

| Layer | Choice / Version | Role in Feature | Notes |
|-------|------------------|-----------------|-------|
| Frontend | Next.js 16.1.6 / React 19.2.3 | App RouterのUI構成 | Static出力を前提に画面配置 | 
| Styling | Tailwind CSS 4 | Slate基調 + ネオンブルーのトークン適用 | ボタンホバーのネオン枠を定義 |
| Fonts | next/font google | Outfit/JetBrains Monoの読み込み | フォントの一元管理 |
| Icons | Hugeicons (asset) | サイドバーのメニューアイコン | SVG or component化を想定 |
| Runtime | Bun | dev/build実行 | Node.js非使用 | 

## Components and Interfaces

### Summary
| Component | Domain/Layer | Intent | Req Coverage | Key Dependencies (P0/P1) | Contracts |
|-----------|--------------|--------|--------------|--------------------------|-----------|
| AppShellLayout | UI | サイドバー常設とページ領域の枠組み | 1.1, 1.2, 3.4, 5.1, 5.2, 5.3, 5.4, 5.5 | StaticContentStore (P0), ThemeTokens (P0) | State |
| Sidebar | UI | ヘッダー/ナビ/アカウント表示 | 4.1, 4.2, 4.3, 4.4, 4.5, 4.6, 4.7, 4.8, 4.9, 4.10, 4.11 | SidebarHeader (P1), SidebarNav (P1), SidebarAccount (P1) | State |
| HomePage | UI | Home画面の概要表示 | 6.1, 6.2, 6.3, 6.4, 6.5, 6.6 | StaticContentStore (P0) | State |
| ChallengesPage | UI | 検索とカード一覧 | 7.1, 7.2, 7.3, 7.4, 7.5, 7.6, 7.7 | StaticContentStore (P0) | State |
| ChallengesModal | UI | 問題詳細とフラグ入力UI | 7.8, 7.9, 7.10, 7.11, 7.12, 7.13, 7.14, 2.2, 2.3 | None | State |
| LeaderboardPage | UI | ランキングテーブル | 8.1, 8.2, 8.3, 8.4 | StaticContentStore (P0) | State |
| StaticContentStore | Data | 静的データの提供 | 1.3, 2.1 | None | State |
| TimeRemainingFormatter | Logic | 残り時間の2単位表示 | 4.9-4.11 | None | Service |
| ThemeTokens | Style | Slate/ネオンブルーのトークン | 5.1-5.5 | Tailwind (P0) | State |

### UI Layer

#### AppShellLayout
| Field | Detail |
|-------|--------|
| Intent | サイドバーとページ領域の配置を固定化する |
| Requirements | 1.1, 1.2, 3.4, 5.1, 5.2, 5.4, 5.5 |

**Responsibilities & Constraints**
- ルートレイアウトでサイドバーを常設しページを切り替える
- Static配布前提のため、外部データ依存を持たない

**Dependencies**
- Inbound: Next.js App Router — ルーティング (P0)
- Outbound: Sidebar — ナビゲーションUI (P0)
- Outbound: ThemeTokens — 配色/フォント (P0)

**Contracts**: Service [ ] / API [ ] / Event [ ] / Batch [ ] / State [x]

**Implementation Notes**
- Integration: `app/layout.tsx`で共通配置を定義
- Validation: 外部データなしを前提に静的データのみ扱う
- Risks: レイアウト変更の影響範囲が広い

#### StaticContentStore
| Field | Detail |
|-------|--------|
| Intent | UIで使う静的データを集約する |
| Requirements | 1.3, 2.1 |

**Responsibilities & Constraints**
- Home/Challenges/Leaderboardに必要な情報を静的に保持
- 外部連携が追加されるまでの置き換え境界を提供

**Dependencies**
- Inbound: HomePage — CTF概要 (P0)
- Inbound: ChallengesPage — 問題一覧 (P0)
- Inbound: LeaderboardPage — ランキング一覧 (P0)
- Outbound: None

**Contracts**: Service [ ] / API [ ] / Event [ ] / Batch [ ] / State [x]

##### State Management
- State model: `CtfInfo`, `Challenge`, `LeaderboardEntry`, `AccountState`
- Persistence & consistency: 静的ファイル内で完結
- Concurrency strategy: なし

**Implementation Notes**
- Integration: `lib`配下に静的データ定義を集約
- Validation: 欠損フィールドがある場合はUIでフォールバック
- Risks: 後続フェーズでの差し替えコスト

#### TimeRemainingFormatter
| Field | Detail |
|-------|--------|
| Intent | 残り時間を上位2単位で整形する |
| Requirements | 4.9, 4.10, 4.11 |

**Responsibilities & Constraints**
- Day/Hour/Minute/Secondの4単位から上位2単位のみを表示
- 0日0時間0分6秒のような端数でも2単位を出力

**Dependencies**
- Inbound: SidebarHeader — 時間表示 (P0)
- Outbound: None

**Contracts**: Service [x] / API [ ] / Event [ ] / Batch [ ] / State [ ]

##### Service Interface
```typescript
interface TimeRemainingFormatter {
  format(input: RemainingTimeInput): RemainingTimeOutput;
}
```
- Preconditions: `remainingSeconds`は0以上
- Postconditions: `primary`と`secondary`が常に存在し、2単位のみを返す
- Invariants: 単位は`d`, `h`, `m`, `s`のいずれか

**Implementation Notes**
- Integration: SidebarHeaderで「Until the start/end」ラベルに結合
- Validation: 0秒以上であることを前提とする
- Risks: 入力が負数の場合の表示崩れ

#### ThemeTokens
| Field | Detail |
|-------|--------|
| Intent | Slate基調とネオンブルーアクセントを統一する |
| Requirements | 5.1, 5.2, 5.3, 5.4, 5.5 |

**Responsibilities & Constraints**
- Slateベースのカラートークンとネオンブルーのアクセントを定義
- ボタンホバー時のネオン枠線を規定

**Dependencies**
- Inbound: AppShellLayout — グローバルスタイル (P0)
- Outbound: Tailwind CSS — トークン適用 (P0)

**Contracts**: Service [ ] / API [ ] / Event [ ] / Batch [ ] / State [x]

**Implementation Notes**
- Integration: `globals.css`とTailwindのカスタムトークンで管理
- Validation: 主要ボタンにホバー枠が適用されていることを確認
- Risks: コントラスト不足による可読性低下

## Data Models

### Domain Model
- UI向けのViewModelを中心に構成する
- すべて静的データで完結し、外部連携は別仕様に委譲する

### Logical Data Model

**Structure Definition**:
```typescript
type CountdownLabel = "Until the start" | "Until the end";
type TimeUnit = "d" | "h" | "m" | "s";

interface RemainingTimeInput {
  label: CountdownLabel;
  remainingSeconds: number;
}

interface RemainingTimeOutput {
  label: CountdownLabel;
  primary: { value: number; unit: TimeUnit };
  secondary: { value: number; unit: TimeUnit };
  formatted: string;
}

interface CtfInfo {
  title: string;
  organizerAddress: string;
  startsAt: string;
  endsAt: string;
  timezone: string;
  summary: string;
  bannerImageUrl: string;
}

interface Challenge {
  id: string;
  title: string;
  authorAddress: string;
  tags: string[];
  summary: string;
}

interface LeaderboardEntry {
  rank: number;
  address: string;
  score: number;
}

type AccountState =
  | { status: "connected"; address: string }
  | { status: "disconnected" };

interface NavItem {
  label: "Home" | "Challenges" | "Leaderboard";
  href: "/" | "/challenges" | "/leaderboard";
  iconName: string;
}
```

**Consistency & Integrity**:
- `AccountState`は接続/未接続のいずれかに限定
- `RemainingTimeOutput`は必ず2単位を保持

## Error Handling

### Error Strategy
UIのみのため、外部通信エラーは発生しない。入力系エラーはUI上のメッセージと視覚的フィードバックで扱う。

### Error Categories and Responses
- **User Errors**: フラグ入力が空 → 入力欄のガイダンス表示
- **System Errors**: 静的データ欠損 → 代替テキストを表示
- **Business Logic Errors**: 検索結果が0件 → 空状態の案内表示

## Testing Strategy

### Unit Tests
- `TimeRemainingFormatter`の2単位出力ルール
- Sidebarのアカウント表示（接続/未接続）
- Challenges検索フィルタリング

### Integration Tests
- サイドバーから各ページへ遷移できること
- Challengesカードからモーダルが開閉できること
- Leaderboardのテーブル列順序が維持されること

### E2E/UI Tests
- Homeのバナー/基本情報表示
- Challengesの検索とカード配置
- LeaderboardのIdenticon配置

## Security Considerations
外部連携を行わないため、認証・送信は対象外。表示するアドレスは静的データに限定し、個人情報を含めない。

## Performance & Scalability
Static配布を前提とするため、初期表示速度を重視する。画像やアイコンは最適化された静的アセットを使用する。
