# Gap Analysis: offline-frontend

## Summary
- 現状のフロントエンドはNext.jsの初期テンプレートのみで、要件を満たすUI構成は未実装。
- ルーティング、サイドバー、Home/Challenges/Leaderboard各画面、モーダル、静的データモデルが不足。
- デザイン要件（Outfit/JetBrains Mono、Slate+ネオンブルー、ネオン枠）およびHugeicons採用が未反映。

## Current State Investigation

### Existing Assets
- `frontend/app/layout.tsx`: ルートレイアウト（Geistフォント、メタデータ）
- `frontend/app/page.tsx`: デフォルトのHomeページ
- `frontend/app/globals.css`: Tailwind/shadcnベースのテーマトークン
- `frontend/lib/utils.ts`: `cn`ユーティリティ
- `frontend/next.config.ts`: React Compiler有効化のみ

### Conventions & Patterns
- App Router構成（`/frontend/app`）が前提
- Tailwind CSS v4、shadcnベースのCSSトークン
- 既存フォントはGeistで、要件のOutfit/JetBrains Monoとは異なる

### Integration Surfaces
- 外部APIやデータ取得のためのクライアントは存在しない
- 既存のコンポーネントライブラリは未整備

## Requirement-to-Asset Map (Gaps)

| Requirement | Needed Assets | Current Assets | Gap Type |
|-------------|--------------|----------------|----------|
| 1.x | Static配布前提のUI構成、静的データモデル | `app/layout.tsx`, `app/page.tsx` | Missing |
| 2.x | 外部連携なしのUI-only設計、送信を抑止するUI | なし | Missing |
| 3.x | Home/Challenges/Leaderboardの各ページ | `app/page.tsx`のみ | Missing |
| 4.x | サイドバー、Identicon、時間フォーマット、Hugeicons | なし | Missing / Unknown |
| 5.x | Slate+ネオンブルーのトークン、Outfit/JetBrains Mono | `globals.css`にGeist基準のトークン | Missing |
| 6.x | Homeのバナー/概要/日時表示UI | なし | Missing |
| 7.x | Challengesの検索UI、カード、モーダル | なし | Missing |
| 8.x | Leaderboardテーブル + Identicon | なし | Missing |

**Unknown / Constraint**
- Hugeicons: 依存関係/配布形態が未確定（ライブラリ or SVGアセット）
- Static出力: Next.js設定（`output: "export"`等）の要否確認が未実施

## Requirements Feasibility Analysis

### Technical Needs
- UI構成: サイドバー付きレイアウト、3画面、モーダル
- UI要素: 検索欄、カード、テーブル、Identicon、バナー
- データモデル: 静的なCTF情報、問題リスト、ランキング
- デザイン: Slate基調、ネオンアクセント、指定フォント

### Constraints
- 外部連携は別仕様で後続実装、UIは静的データで完結
- Arweave配布前提のStatic + CSR

## Implementation Approach Options

### Option A: Extend Existing Pages
- **Approach**: `app/page.tsx`をHomeとして拡張し、`app/challenges/page.tsx`、`app/leaderboard/page.tsx`を追加
- **Pros**: 追加ファイルが少なく、最短で進行可能
- **Cons**: 画面ごとの重複が増えやすい、サイドバー共通化が弱い

### Option B: Create New Component Layers
- **Approach**: サイドバー/カード/モーダル/テーブルを`components/`に新設し、ページは組み立てに専念
- **Pros**: 再利用性と保守性が高い、UI変更に強い
- **Cons**: 初期構成が多く、設計負荷が増える

### Option C: Hybrid Approach
- **Approach**: ルートレイアウトでサイドバー共通化、ページごとのUIは必要最低限の新規コンポーネントに切り分け
- **Pros**: 速度と保守性のバランスが良い
- **Cons**: 境界が曖昧になると再編が必要

## Effort & Risk
- **Effort**: M（3–7日）
  - 画面数が多く、レイアウト/モーダル/検索/テーブルの実装が必要
- **Risk**: Medium
  - Hugeicons導入やStatic出力要件の適合検証が必要

## Research Needed
- Hugeiconsの提供形態とライセンス、React向け利用方法
- Next.jsのStatic出力設定（`output: "export"`）とArweave配布の相性
- Identicon生成方法（ライブラリ/自前生成）

## Recommendations for Design Phase
- Option C（ハイブリッド）をベースにし、サイドバー常設＋ページ単位構成で整理
- 静的データモデルを`lib`に定義し、後続の外部連携仕様に置換可能な境界を確保
- Icons/Identicon/Fontsは早期に利用方式を確定してUI設計に反映
