# Claude Code + Codex CLI オーケストレーションシステム

## システム概要

```
ユーザー
  │
  ▼
┌─────────────────────────────────────┐
│  Claude Code（メインエージェント）    │
│  - 実装・ファイル操作・git・テスト    │
│  - ユーザーとの対話（日本語）         │
│  - 最終的な判断と実行                │
└──────────────┬──────────────────────┘
               │ 「うーん、これどうしよう？」
               │ と思ったら相談
               ▼
┌─────────────────────────────────────┐
│  Codex CLI（深い推論エンジン）        │
│  - gpt-5.2-codex モデル             │
│  - 設計判断 / デバッグ分析           │
│  - アーキテクチャレビュー            │
│  - リファクタリング提案              │
│  - 複雑タスクの計画立案              │
└──────────────┬──────────────────────┘
               │ JSON形式で分析結果を返却
               ▼
┌─────────────────────────────────────┐
│  Claude Code が結果を受け取り        │
│  日本語でユーザーに報告して実装へ     │
└─────────────────────────────────────┘
```

## 前提条件

### Codex CLI のインストール確認

```bash
# Codex CLI がインストールされているか確認
codex --version

# インストールされていない場合
npm install -g @openai/codex

# OpenAI API キーの設定
export OPENAI_API_KEY="your-api-key-here"
```

### jq のインストール（推奨）

結果パースの精度向上のため `jq` のインストールを推奨します。

```bash
# Windows (scoop)
scoop install jq

# Windows (chocolatey)
choco install jq

# macOS
brew install jq
```

## ディレクトリ構成

```
.claude/
  CLAUDE.md                  # Claude Code の行動指針
  commands/
    ask-codex.md             # /ask-codex コマンド定義
    delegate-codex.md        # /delegate-codex コマンド定義

.codex/
  AGENTS.md                  # Codex への共通指示
  prompts/
    design.md                # 設計判断用テンプレート
    debug.md                 # デバッグ分析用テンプレート
    review.md                # コードレビュー用テンプレート
    refactor.md              # リファクタリング提案用テンプレート
    plan.md                  # 計画立案用テンプレート

orchestrator/
  ask_codex.sh               # Analysis Only 実行スクリプト
  delegate_codex.sh          # Delegate Work 実行スクリプト
  parse_result.sh            # 結果パーススクリプト

tmp/                         # 一時ファイル（.gitignore 済み）
```

## コマンドの使い方

### /ask-codex — 分析のみ（Analysis Only）

Codex に質問して分析結果を得る。ファイル変更なし。

```
/ask-codex How should I structure a user authentication module?
/ask-codex このAPIのエラーハンドリングはどう設計すべき？
/ask-codex What's the best approach for implementing pagination in this REST API?
```

### /delegate-codex — 作業委譲（Delegate Work）

テンプレート付きで Codex に深い分析を委譲する。

```
/delegate-codex design Design a plugin system for the application
/delegate-codex debug The API returns 500 when processing large payloads
/delegate-codex review Review the authentication middleware implementation
/delegate-codex refactor The user service has grown too large and needs splitting
/delegate-codex plan Plan the migration from REST to GraphQL
```

### 直接スクリプト実行

Claude Code のコマンドを使わず、スクリプトを直接実行することも可能：

```bash
# Analysis Only
bash orchestrator/ask_codex.sh "How should I handle database migrations?"
# → tmp/codex_analysis_<timestamp>.json に結果が保存される

# Delegate Work
bash orchestrator/delegate_codex.sh design "Design a caching layer for the API"
# → tmp/codex_delegate_<timestamp>.json に結果が保存される

# 結果のパース
bash orchestrator/parse_result.sh tmp/codex_analysis_<timestamp>.json
```

## いつ Codex に相談するか — 判断フローチャート

```
タスクを受け取った
  │
  ├── 単純な変更？（タイポ修正、1行変更、標準操作）
  │     └── YES → 自分でやる（Codex不要）
  │
  ├── 解が自明？
  │     └── YES → 自分でやる（Codex不要）
  │
  ├── 「うーん、これどうしよう？」と思った？
  │     └── YES → Codex に相談 ↓
  │
  ├── 設計判断が必要？
  │     └── YES → /delegate-codex design ...
  │
  ├── 3ファイル以上の変更？
  │     └── YES → /delegate-codex plan ...
  │
  ├── バグの原因が不明？ or 最初の修正が失敗？
  │     └── YES → /delegate-codex debug ...
  │
  ├── コードの品質が気になる？
  │     └── YES → /delegate-codex review ...
  │
  ├── リファクタリングしたい？
  │     └── YES → /delegate-codex refactor ...
  │
  └── 上記のどれでもない軽い質問？
        └── /ask-codex <質問>
```

## Codex の出力フォーマット

Codex は以下の JSON 形式で結果を返します：

```json
{
  "type": "analysis|plan|review|debug",
  "summary": "要点（英語）",
  "recommendation": "推奨アプローチ",
  "options": [
    { "label": "Option A", "pros": [...], "cons": [...] }
  ],
  "tradeoffs": "トレードオフ",
  "confidence": 0.85,
  "warnings": ["注意点"],
  "next_steps": ["具体的なアクション"]
}
```

## トラブルシューティング

### Codex CLI が見つからない

```bash
# PATH を確認
which codex

# npm グローバルインストール
npm install -g @openai/codex
```

### API キーエラー

```bash
# 環境変数を確認
echo $OPENAI_API_KEY

# 設定
export OPENAI_API_KEY="sk-..."
```

### モデルが利用できない

`gpt-5.2-codex` が利用できない場合、`orchestrator/ask_codex.sh` と `orchestrator/delegate_codex.sh` 内の `-m gpt-5.2-codex` を利用可能なモデルに変更してください。

### 結果が JSON でない

Codex が正しい JSON を返さない場合があります。`parse_result.sh` はマークダウンコードブロック内の JSON も抽出を試みますが、失敗する場合は `tmp/` 内の生ファイルを直接確認してください。

```bash
cat tmp/codex_analysis_<timestamp>.json
```

### jq がインストールされていない

`parse_result.sh` は jq なしでも動作しますが、パース精度が低下します。正確な結果を得るには jq をインストールしてください。

### スクリプトに実行権限がない

```bash
chmod +x orchestrator/*.sh
```

### tmp ディレクトリがない

```bash
mkdir -p tmp
```
