# /ask-codex コマンド

Analysis Only モードで Codex CLI に相談するコマンド。

## 実行手順

ユーザーの入力: $ARGUMENTS

1. ユーザーの質問（$ARGUMENTS）を英語に翻訳する。質問が既に英語の場合はそのまま使う。

2. `orchestrator/ask_codex.sh` をバックグラウンドで実行する:
   ```bash
   bash orchestrator/ask_codex.sh "<英語に翻訳した質問>" &
   ```
   バックグラウンド実行中は並行して他の作業を進めてよい。

3. 実行完了後、出力されたファイルパスを使って `orchestrator/parse_result.sh` で結果をパースする:
   ```bash
   bash orchestrator/parse_result.sh <結果ファイルパス>
   ```

4. パース結果を**日本語で**ユーザーに報告する。報告には以下を含める:
   - 要点（Summary）
   - 推奨アプローチ（Recommendation）
   - トレードオフ（Tradeoffs）
   - 確信度（Confidence）
   - 注意点（Warnings）があれば
   - 次のアクション（Next Steps）

5. Codex の提案をもとに、Claude Code 自身が実装方針を決定し、ユーザーに次のステップを提示する。

## 注意事項
- Codex に実装を丸投げしない。分析結果を参考に Claude Code が判断する。
- Codex の回答が不十分な場合は、質問を具体化して再度相談してよい。
- エラーが発生した場合は、エラー内容をユーザーに伝え、代替手段を提案する。
