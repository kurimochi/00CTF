# Technology Stack

## Architecture

オンチェーンのスコアボードコントラクトと、ZK証明を検証するVerifierコントラクトの二層構成。証明生成はオフチェーンの回路(Nargo/Noir)で行う。

## Core Technologies

- **Language**: Solidity (0.8.x)
- **Framework**: Foundry
- **ZK**: Noir / Nargo / Barretenberg

## Key Libraries

- OpenZeppelin `EnumerableSet` (集合・重複防止)

## Development Standards

### Type Safety

- Solidityの型を明示し、`uint256`や固定長配列を優先

### Code Quality

- `via_ir`と高い`optimizer_runs`で最適化重視

### Testing

- Foundryの`forge test`を前提(必要に応じて追加)

## Development Environment

### Required Tools

- Foundry (forge/cast)
- Nargo (Noir toolchain)

### Common Commands
```bash
# Build: forge build
# Test: forge test
# ZK compile: nargo compile
```

## Key Technical Decisions

- フラグ検証をZK証明に委譲し、オンチェーンには検証と集計のみを残す
- Verifierは回路生成物をそのままSolidityに組み込み、手動編集を避ける

---
_主要な技術と判断基準のみ記載する。_
