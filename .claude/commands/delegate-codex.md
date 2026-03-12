# /delegate-codex コマンド

テンプレート付きで Codex CLI に深い分析を委譲するコマンド。

## 実行手順

ユーザーの入力: $ARGUMENTS
（形式: `<プロンプト種別> <タスク説明>`）

1. $ARGUMENTS から**プロンプト種別**と**タスク説明**を分離する。
   - プロンプト種別（第1引数）: `design` / `debug` / `review` / `refactor` / `plan`
   - タスク説明（残りの引数）: 委譲するタスクの説明

2. タスク説明を英語に翻訳する。既に英語の場合はそのまま使う。

3. `orchestrator/delegate_codex.sh` をバックグラウンドで実行する:
   ```bash
   bash orchestrator/delegate_codex.sh <種別> "<英語に翻訳したタスク説明>" &
   ```
   バックグラウンド実行中は並行して他の作業を進めてよい。

4. 実行完了後、出力されたファイルパスを使って `orchestrator/parse_result.sh` で結果をパースする:
   ```bash
   bash orchestrator/parse_result.sh <結果ファイルパス>
   ```

5. パース結果を**日本語で**ユーザーに報告する。報告には以下を含める:
   - 要点（Summary）
   - 推奨アプローチ（Recommendation）
   - 選択肢とトレードオフ（Options & Tradeoffs）
   - 確信度（Confidence）
   - 注意点（Warnings）があれば
   - 次のアクション（Next Steps）

6. 次のアクションとして以下を提示する:
   - Codex の提案に基づいて Claude Code が実装するか
   - 追加の相談が必要か
   - ユーザーの判断が必要な点があるか

## プロンプト種別の説明

| 種別 | 用途 | テンプレート |
|---|---|---|
| `design` | 設計判断 | `.codex/prompts/design.md` |
| `debug` | デバッグ分析 | `.codex/prompts/debug.md` |
| `review` | コードレビュー | `.codex/prompts/review.md` |
| `refactor` | リファクタリング提案 | `.codex/prompts/refactor.md` |
| `plan` | 複雑タスクの計画立案 | `.codex/prompts/plan.md` |

## 注意事項
- 種別が不正な場合はエラーメッセージを表示し、有効な種別一覧を提示する。
- Codex の提案はあくまで参考。最終的な実装判断は Claude Code が行う。
- エラー時はユーザーに報告し、`/ask-codex` での簡易相談を代替案として提案する。
