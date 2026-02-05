# Project Structure

## Organization Philosophy

スマートコントラクト中心で、ZK回路と生成物を補助的に分離する構成。

## Directory Patterns

### Smart Contracts
**Location**: `/src/`  
**Purpose**: スコアボード本体とVerifier関連のSolidityコントラクト  
**Example**: `src/00CTF.sol`, `src/Verifier.sol`

### ZK Circuit
**Location**: `/flag_verifier/`  
**Purpose**: Noir回路と生成物(証明関連のアーティファクト)  
**Example**: `flag_verifier/src/main.nr`, `flag_verifier/target/`

### Tests & Fixtures
**Location**: `/test/`  
**Purpose**: テストや入力データの補助ファイル  
**Example**: `test/contract.txt`

## Naming Conventions

- **Files**: コントラクト名に合わせたPascalCaseまたは識別しやすい命名
- **Contracts**: PascalCase
- **Functions**: lowerCamelCase
- **Constants**: UPPER_SNAKE_CASE

## Import Organization

```solidity
import { EnumerableSet } from "@openzeppelin/contracts/utils/structs/EnumerableSet.sol";
import { IVerifier } from "./Verifier.sol";
```

**Path Aliases**:
- `@openzeppelin/`: Foundryのremappingsで外部依存に解決

## Code Organization Principles

- Verifier生成物は`src/Verifier.sol`に集約し、手動編集を避ける
- 本体コントラクトは`IVerifier`経由で検証を呼び出し、依存を分離
- 生成物や証明データは`flag_verifier/target/`に集める

---
_構造のパターンを示し、詳細なツリー列挙は避ける。_
