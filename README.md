# skills

チームの作業を GitHub の issue を単位として進めるための、エージェント向けの skills である。
作業はソフトウェアの変更に限らず、運用、設計、企画、資料、WBS を含む。
ソフトウェアの変更は仕様先行で進める。
特定の言語、タスクランナー、インターフェース定義言語に依存しない内容だけを置く。

| skill | 使う場面 |
| --- | --- |
| [`spec-first-workflow`](skills/spec-first-workflow/SKILL.md) | 開発サイクル、証拠の要件、テスト方針、既存コードの変更、仕様にない振る舞いの分類を確かめるとき。ほかの skill が参照する |
| [`design-guidelines`](skills/design-guidelines/SKILL.md) | モジュールの境界、依存、型、作用、失敗、HTTP API を設計するとき。コードを書く、レビューするとき |
| [`new-issue`](skills/new-issue/SKILL.md) | 一つの作業を issue にするとき（既定では下書きを書く） |
| [`work-on-issue`](skills/work-on-issue/SKILL.md) | issue に取り組み、成果物を完了条件まで仕上げるとき。成果物の種類（ソフトウェアの変更、運用作業、文書）ごとに進め方を分ける |
| [`merge-without-pr`](skills/merge-without-pr/SKILL.md) | 個人の開発や小さな直しで、Pull Request を作らずに作業ブランチを基準ブランチへ取り込むとき |
| [`spec-change`](skills/spec-change/SKILL.md) | 実装の前に仕様を変えるとき |
| [`update-design`](skills/update-design/SKILL.md) | 構造、境界、技術の変更を現在状態の設計文書へ反映するとき |

## 作業の単位を issue と Pull Request にする理由

作業の記録をリポジトリ内のファイルとして持つ方式は、一人で並列に作業する間はよく働く。
しかしチームでは、push されるまでほかの人から見えない、担当者と通知を持てない、同じ記録を複数の人が書き換えて衝突する、番号を配る主体がない、という問題が出る。
issue はこれらを GitHub の機能で解決する。

そこで、記録を次のように分ける。

| 内容 | 置き場所 |
| --- | --- |
| 動機、対象範囲、対象外、完了条件、起票時の簡単な設計と着手時の具体化 | issue |
| 分割した成果の親子関係と、先に終える必要がある issue | sub-issue と issue の依存関係 |
| 進捗（未着手、作業中、レビュー中、完了） | GitHub Project の Status |
| ソフトウェアの変更の要約、仕様影響、証拠、実行した検査 | Pull Request の説明。マージコミットまたは squash のコミットの本文として履歴に残す |
| 運用作業の実施記録、リポジトリの外に置いた成果物へのリンクと要約 | issue のコメント |
| 完了後も有効な結論（仕様、設計、判断） | リポジトリの現在状態の文書 |

issue と Pull Request は作業の履歴であり、現在の仕様と設計の一次情報源にはしない。

## 導入

リポジトリを任意の場所へ clone し、使う skill のディレクトリを、エージェントが skills を読む場所へシンボリックリンクする。

```sh
git clone https://github.com/ambi/skills.git ~/.local/share/agent-skills/skills
for s in spec-first-workflow design-guidelines new-issue work-on-issue merge-without-pr spec-change update-design; do
  ln -s ~/.local/share/agent-skills/skills/skills/$s ~/.agents/skills/$s
done
```

skill はほかの skill を名前で参照する。
一部だけを導入するときも、参照先の `spec-first-workflow` は導入する。

## 利用するリポジトリが決める値

skills は、リポジトリごとに異なりうる値（ブランチ名、マージ方式、ラベル、検査のコマンド、仕様と設計文書の置き場所）を、差し込み点の名前で参照する。
差し込み点の一覧とデフォルトは、[開発プロセスの設定](skills/spec-first-workflow/references/process-settings.md)にある。
利用するリポジトリは、`AGENTS.md`（または `CLAUDE.md`）の `## 開発プロセスの設定` の節に、デフォルトと違う値と、デフォルトのない値（検査のコマンド、仕様と設計文書の置き場所）を書く。

デフォルトのマージ方式（merge commit で、件名と本文を Pull Request のタイトルと説明にする）は、リポジトリの設定で合わせる。

```sh
gh api -X PATCH repos/<所有者>/<リポジトリ> -F allow_merge_commit=true \
  -f merge_commit_title=PR_TITLE -f merge_commit_message=PR_BODY
```
