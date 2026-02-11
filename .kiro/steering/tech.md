# 技術スタック

## アーキテクチャ

- オンチェーンのスコア管理と、オフチェーンのWeb UIを分離
- フロントエンドはサーバーを仮定せず、Arweaveで配布するStatic + CSR構成
- フラグ検証はZK回路/証明を想定し、Bunベースの検証ツールを併設

## コア技術

- **言語**: TypeScript
- **フレームワーク**: Next.js（App Router）
- **ランタイム**: Bun（frontend/flag_verifier）

## 主要ライブラリ

- Tailwind CSS（ユーティリティベースのUI）
- Radix UI / shadcn系ユーティリティ（UIプリミティブ）
- clsx + tailwind-merge（クラス合成）
- circomlib（ZK検証向けライブラリ）

## 開発標準

### 型安全性
TypeScript strict を前提とする。

### コード品質
Biomeでlint/formatを統一する。

### テスト
明示的なテスト基盤は未整備。必要に応じて追加する。

## 開発環境

### 必要ツール
- Bun（frontend/flag_verifierの実行）
- Sui CLI
- circom
- snarkjs

### よく使うコマンド
```bash
# frontend
bun run dev
bun run build
bun run start
bun run lint
bun run format

# flag_verifier
bun install
bun run index.ts
```

## 重要な技術判断

- スコア管理はSuiチェーンのコントラクトに委譲し、中央集権的なサーバー依存を避ける。
- Next.js App RouterとReact 19を採用し、React Compilerを有効化する。
- 配布はArweaveを前提とし、フロントエンドはStatic + CSRで完結させる。
- UIはTailwindのユーティリティ指向で統一する。

---
_依存の羅列ではなく、開発判断に影響する技術のみ記録する_

updated_at: 2026-02-11
