# Research & Design Decisions

---
**Purpose**: Capture discovery findings, architectural investigations, and rationale that inform the technical design.
---

## Summary
- **Feature**: `offline-frontend`
- **Discovery Scope**: Extension
- **Key Findings**:
  - Next.js App Routerの`/frontend/app`配下に画面を追加する構成が既存パターンと一致する。
  - 本仕様はUIのみでStatic出力が前提のため、外部APIやデータ取得の契約は不要。
  - サイドバー常設レイアウトとページ単位のUI構成が要件を最小の境界で満たす。

## Research Log

### 既存フロントエンド構成の確認
- **Context**: 画面追加の拡張点を把握するため
- **Sources Consulted**: `.kiro/steering/structure.md`, `.kiro/steering/tech.md`, `/frontend/app/layout.tsx`, `/frontend/app/page.tsx`
- **Findings**:
  - App Router規約で`/frontend/app`にページを配置する。
  - ルートレイアウトでグローバルなフォント/スタイルを管理する。
  - Path Aliasは`@/`で`/frontend`ルートを指す。
- **Implications**: ページやレイアウトはApp Router配下で定義し、共通UIは`/frontend/lib`または`/frontend/components`に集約する。

### Static出力前提と外部連携の分離
- **Context**: UIのみ実装という要件の境界を明確化するため
- **Sources Consulted**: `.kiro/specs/offline-frontend/requirements.md`, `.kiro/steering/tech.md`
- **Findings**:
  - 外部連携は別仕様で扱う前提のため、API契約や送信処理を定義しない。
  - 画面表示データはローカル定義で十分。
- **Implications**: 静的データモデルを導入し、将来の外部連携に置き換えられる境界を用意する。

### デザイン要件の適用範囲
- **Context**: フォント/配色/アイコン指定の反映範囲を整理するため
- **Sources Consulted**: `.kiro/specs/offline-frontend/requirements.md`
- **Findings**:
  - OutfitとJetBrains Monoを採用する。
  - Slate基調＋ネオンブルーアクセント、ボタンホバーのネオン枠を必須とする。
  - HugeiconsはUIの視認性に関わるため、アイコン境界をコンポーネントで管理する。
- **Implications**: テーマトークンとアイコンコンポーネントを分離し、UI層の再利用性を確保する。

## Architecture Pattern Evaluation

| Option | Description | Strengths | Risks / Limitations | Notes |
|--------|-------------|-----------|---------------------|-------|
| App Router + Sidebar Layout | ルートレイアウトにサイドバーを常設しページを差し替える | 既存規約と一致、ページ追加が容易 | サイドバーの密結合に注意 | 既存App Routerパターンに整合 | 
| Single Page View Switch | 単一ページ内でビューを切り替える | 実装量が少ない | ルーティング要件に不適合 | `/challenges`等の要件と不一致 |

## Design Decisions

### Decision: 静的データモデルによるUI提供
- **Context**: 外部連携が対象外で、Static出力が前提
- **Alternatives Considered**:
  1. UI内に直接データを埋め込む
  2. UIと分離した静的データモデルを用意する
- **Selected Approach**: UIとは別に静的データモデルを定義し、ページに渡す
- **Rationale**: 後続の外部連携仕様への置き換えが容易になる
- **Trade-offs**: 初期構成がやや冗長になる
- **Follow-up**: 実装時にデータモデルとページの境界を明確化する

### Decision: サイドバー常設レイアウト
- **Context**: Home/Challenges/Leaderboardの横断ナビゲーションが必須
- **Alternatives Considered**:
  1. 各ページに個別サイドバーを設置
  2. ルートレイアウトで常設する
- **Selected Approach**: ルートレイアウトで常設
- **Rationale**: UIの一貫性と保守性を確保できる
- **Trade-offs**: レイアウト変更時の影響範囲が大きい
- **Follow-up**: レイアウト変更に備えたコンポーネント分割を行う

## Risks & Mitigations
- 静的データが後続仕様と乖離するリスク — 置き換え用のデータ境界を明示
- サイドバーの複雑化 — 表示領域を分割し責務を限定
- アイコン/フォントの差し替え負荷 — コンポーネント/トークンの一元化

## References
- `.kiro/steering/tech.md` — 技術スタックの前提
- `.kiro/steering/structure.md` — App Router配置規約
- `.kiro/specs/offline-frontend/requirements.md` — 要件定義
