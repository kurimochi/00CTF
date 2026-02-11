# プロジェクト構成

## 構成方針

- ルート直下に領域を分けるシンプルな構成（frontendとflag_verifierの分離）
- UIはNext.jsのApp Router規約に従い、ルーティングと画面を同居させる
- フロントエンドはStatic + CSRとして配布し、Arweaveでホスティング可能な形にまとめる
- ZK検証ロジックはフロントエンドから独立させ、運用や実験を容易にする

## ディレクトリパターン

### フロントエンド（Next.js App Router）
**Location**: `/frontend/`  
**Purpose**: 参加者向けWeb UIとルーティングを提供  
**Example**: `app/page.tsx`, `app/layout.tsx`, `lib/utils.ts`

### フラグ検証ツール
**Location**: `/flag_verifier/`  
**Purpose**: ZKベースのフラグ検証ロジックをBunで実行  
**Example**: `index.ts`

### 検証・実験用ファイル
**Location**: `/test/`  
**Purpose**: ローカル検証や設定のバックアップなど、非プロダクション用途  
**Example**: 検証用の設定ファイル

## 命名規約

- **Files**: Next.js App Routerの規約に従う（`page.tsx`, `layout.tsx` など）
- **Components**: PascalCase
- **Functions**: camelCase

## インポート構成

```typescript
import { cn } from "@/lib/utils" // frontendルートからの絶対パス
import { Local } from "./local"  // 相対パス
```

**Path Aliases**:
- `@/`: `frontend` のプロジェクトルート

## コード整理の原則

- UI/ルーティングは `app/` に集約し、共通ユーティリティは `lib/` に置く
- flag_verifier はUIやフレームワーク依存を持たず、単体で実行可能に保つ

---
_ファイルツリーの羅列ではなく、構成規約として再利用できる形で記録する_

updated_at: 2026-02-11
