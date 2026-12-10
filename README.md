# skills

チームの作業を GitHub の issue を単位として進めるための、エージェント向けの skills である。
作業はソフトウェアの変更に限らず、運用、設計、企画、資料、WBS を含む。
ソフトウェアの変更は仕様先行で進める。
特定の言語、タスクランナー、インターフェース定義言語に依存しない内容だけを置く。

| skill | 使う場面 |
| --- | --- |
| [`spec-first-workflow`](skills/spec-first-workflow/SKILL.md) | 開発サイクル、証拠の要件、テスト方針、既存コードの変更、仕様にない振る舞いの分類を確かめるとき。ほかの skill が参照する |
| [`design-guidelines`](skills/design-guidelines/SKILL.md) | モジュールの境界、依存、型、作用、失敗を設計するとき。コードを書く、レビューするとき |
| [`new-issue`](skills/new-issue/SKILL.md) | 一つの作業を issue として起票するとき |
| [`resolve-issue`](skills/resolve-issue/SKILL.md) | issue に取り組み、成果物を完了条件まで仕上げるとき。成果物の種類（ソフトウェアの変更、運用作業、文書）ごとに進め方を分ける |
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
| ソフトウェアの変更の要約、仕様影響、証拠、実行した検査 | Pull Request の説明。squash merge のコミット本文になる |
| 運用作業の実施記録、リポジトリの外に置いた成果物へのリンクと要約 | issue のコメント |
| 完了後も有効な結論（仕様、設計、判断） | リポジトリの現在状態の文書 |

issue と Pull Request は作業の履歴であり、現在の仕様と設計の一次情報源にはしない。

## 導入

リポジトリを任意の場所へ clone し、使う skill のディレクトリを、エージェントが skills を読む場所へシンボリックリンクする。

```sh
git clone https://github.com/ambi/skills.git ~/.local/share/agent-skills/skills
for s in spec-first-workflow design-guidelines new-issue resolve-issue spec-change update-design; do
  ln -s ~/.local/share/agent-skills/skills/skills/$s ~/.agents/skills/$s
done
```

skill はほかの skill を名前で参照する。
一部だけを導入するときも、参照先の `spec-first-workflow` は導入する。

## 利用するリポジトリが決める値

skills は具体的なコマンドやパスを書かず、次の差し込み点の名前で参照する。
利用するリポジトリは、`AGENTS.md`（または `CLAUDE.md`）に `## 開発プロセスの設定` の節を置き、各値を書く。
値のない差し込み点に当たったら、エージェントは利用者に値を尋ね、その節への追記を提案する。

| 差し込み点 | 書く内容 | 例 |
| --- | --- | --- |
| 基準ブランチ | Pull Request の取り込み先とマージ方式 | `main`、squash merge |
| ブランチ名 | issue 番号からブランチ名を作る規則 | `issue/<番号>-<短い名前>` |
| ラベル | 種類（Issue Types を使わない場合）、優先度、リスク、準備状態（着手前に決めることが残る）のラベルの語彙 | `kind:feature`、`priority:p2`、`risk:high`、`needs-decision` |
| Project | かんばんに使う GitHub Project の所有者と番号、Status の値、ラベルと対応させるフィールド | `ambi/3`、`Todo`、`In Progress`、`In Review`、`Done` |
| 局所検査 | 一つのテストやパッケージを検査するコマンド | タスクランナーのタスク名 |
| 集約検査 | Pull Request の前に通す検査のコマンド | CI と同じ検査を実行するタスク |
| 仕様の置き場所 | 規範仕様の文書と、その形式を定める文書 | `docs/specs/` |
| 規範 ID | 要件や例の ID の形式と、テストから ID を引用する構文 | テスト関数の直前の注釈 |
| インターフェース定義 | 公開契約を書く言語と、派生物を再生成するコマンド | OpenAPI、Protocol Buffers |
| 設計文書 | 現在状態の設計を置く文書と、どの事実をどの文書が持つかの割り当て。`design-guidelines` より具体的な規則（層の名前、依存規則、API の規則）もここに置く | `docs/design/` |
| 公開状態 | 既存の利用者が頼る振る舞いがあるか。あれば、既存コードを変える前に特性化テストで固定する | `unpublished`、`published` |

## 範囲

HTTP API の設計規則（リソースの命名、ステータスコード、エラーの形式、ページング、冪等性）は、まだ含めていない。
利用するリポジトリの設計文書に置く。
