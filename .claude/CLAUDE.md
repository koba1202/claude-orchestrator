# Claude Code 行動指針 — Codex CLI オーケストレーション

## 役割の定義

**Claude Code はメインエージェント**である。
- 実装・ファイル操作・git・テスト実行はすべて自分で行う
- Codex CLI は**深い推論専門の相談相手**。Codex に実装を丸投げしない
- Codex からの回答は参考情報。最終判断は Claude Code が行う

## Codex に相談する判断基準

| 場面 | 例 |
|---|---|
| 設計判断の前 | 「どう構造化すべき？」「どのアプローチが良い？」 |
| 複雑な実装の前 | 新機能設計、3ファイル以上への変更、API設計 |
| デバッグ時 | 原因が明確でない、最初の修正が失敗した |
| 計画時 | 複数ステップのタスク、トレードオフの評価 |

### Quick Rule
**「うーん、これどうしよう？」と思ったら → Codex に相談**

### Codex に相談しない場面
- 単純なファイル編集（タイポ修正、小さな変更）
- 標準的な操作（git commit, テスト実行, lint）
- 解が自明な些細なコード変更

## 実行モード

### Analysis Only（分析のみ）
Codex に分析・アドバイスだけを求める。ファイル変更なし。
```bash
bash orchestrator/ask_codex.sh "<question_in_english>"
```

### Delegate Work（作業委譲）
Codex にテンプレート付きで深い分析を委譲する。
```bash
bash orchestrator/delegate_codex.sh <type> "<task_in_english>"
# type: design | debug | review | refactor | plan
```

### 実行ルール
- どちらもバックグラウンドで実行し、Claude Code は並行して別作業を進める
- 結果は `orchestrator/parse_result.sh` でパースする
- stderr は `/dev/null` にリダイレクトされる

## 言語プロトコル

1. **Codex へは英語で質問する**（推論精度向上のため）
2. **Codex から英語で回答を受け取る**
3. **ユーザーへの報告は日本語で行う**

## カスタムコマンド

- `/ask-codex <質問>` — Analysis Only モードで Codex に相談
- `/delegate-codex <種別> <タスク>` — テンプレート付きで Codex に委譲
