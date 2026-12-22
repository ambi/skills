# skills

エージェント向けの skills である。
issue の作業の skills と、どのリポジトリでもそのまま使う汎用の skills の二つを置く。

## issue の作業の skills

チームの作業を GitHub の issue を単位として進める。
作業はソフトウェアの変更に限らず、運用、設計、企画、資料、WBS を含む。
ソフトウェアの変更は仕様先行で進める。
特定の言語、タスクランナー、インターフェース定義言語に依存しない内容だけを置く。
利用するリポジトリへ写す雛形であり、写した後はそのリポジトリが所有する（[導入](#導入)）。

| skill | 使う場面 |
| --- | --- |
| [`spec-first-workflow`](skills/spec-first-workflow/SKILL.md) | 開発サイクル、証拠の要件、テスト方針、既存コードの変更、仕様にない振る舞いの分類を確かめるとき。ほかの skill が参照する。写した後は利用するリポジトリの開発文書になる |
| [`design-guidelines`](skills/design-guidelines/SKILL.md) | モジュールの境界、依存、型、作用、失敗、HTTP API を設計するとき。コードを書く、レビューするとき。写した後は利用するリポジトリの開発文書になる |
| [`new-issue`](skills/new-issue/SKILL.md) | 一つの作業を issue にするとき（既定では下書きを書く） |
| [`work-on-issue`](skills/work-on-issue/SKILL.md) | issue に取り組み、成果物を完了条件まで仕上げるとき。成果物の種類（ソフトウェアの変更、運用作業、文書）ごとに進め方を分ける |
| [`merge-without-pr`](skills/merge-without-pr/SKILL.md) | 個人の開発や小さな直しで、Pull Request を作らずに作業ブランチを基準ブランチへ取り込むとき |
| [`spec-change`](skills/spec-change/SKILL.md) | 実装の前に仕様を変えるとき |
| [`update-design`](skills/update-design/SKILL.md) | 構造、境界、技術の変更を現在状態の設計文書へ反映するとき |
| [`import-skills`](skills/import-skills/SKILL.md) | 写した skill にリポジトリの値とリンクを入れるとき。上流の改善を選んで取り込むとき |

## 汎用の skills

差し込み点を持たず、どのリポジトリでもそのまま使える。
利用者の環境（`~/.agents/skills/` など）からこのリポジトリの clone へリンクして共有する。
リポジトリに合わせて直したくなったら、`bin/skills add` で写してもよい。

| skill | 使う場面 |
| --- | --- |
| [`repository-tooling`](skills/repository-tooling/SKILL.md) | リポジトリの開発ツールを整えるとき。新しく checkout した状態から手元の開発と CI を再現できるかを監査するとき。既定の選択（mise など）を持つ |
| [`commit`](skills/commit/SKILL.md) | 作業ツリーの変更を Conventional Commits の形式でコミットするとき |
| [`japanese-tech-writing`](skills/japanese-tech-writing/SKILL.md) | 日本語の技術文書を書く、推敲するとき |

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

issue の作業の skills は、利用するリポジトリへ写し、以後はそのリポジトリのファイルとして直す。
規則を利用するリポジトリの開発文書に置けば、文書サイトや検索でまとめて読め、エージェントもリポジトリに合わせて直す対象として扱う。
代わりに、このリポジトリの改善は自動では届かない。取り込む改善は、利用するリポジトリが選ぶ。

1. このリポジトリを任意の場所へ clone する。

   ```sh
   git clone https://github.com/ambi/skills.git ~/src/skills
   ```

2. 利用するリポジトリへ skill を写す。`import-skills` は常に一緒に写る。

   ```sh
   ~/src/skills/bin/skills add spec-first-workflow design-guidelines new-issue work-on-issue \
     merge-without-pr spec-change update-design --to <利用するリポジトリ>
   ```

   `--all` は汎用の skills も含めて、このリポジトリの skill をすべて写す。

   写した skill は `.agents/skills/` に入り、写した元のパス、写した先、コミットが `.agents/upstream.tsv` に記録される。
   エージェントが `.agents/skills/` を読まないなら（Claude Code は `.claude/skills/` を読む）、そこから `.agents/skills` へシンボリックリンクを置く。
3. 利用するリポジトリで、エージェントに `import-skills` に従わせる。
   リポジトリごとに違う値（ブランチ名、検査のコマンド、仕様と設計文書の置き場所など）を写した skill に書き込み、参照型の `spec-first-workflow` と `design-guidelines` を開発文書として置く。

skill はほかの skill を名前で参照する。
一部だけを写すときも、参照先の skill を写すか、`import-skills` で参照を開発文書へのリンクに替える。

## 上流の改善の取り込み

`.agents/upstream.tsv` のコミットから最新までの、このリポジトリの変更を見る。

```sh
git -C ~/src/skills pull --ff-only
~/src/skills/bin/skills diff --to <利用するリポジトリ>
```

出力は、写したものごとの上流の差分と、まだ写していない skill である。
利用するリポジトリが書き換えた箇所は含まない。
取り込む変更は、利用するリポジトリで `import-skills` に従って選び、そのリポジトリの値とリンクで反映する。

## 差し込み点

skills は、リポジトリごとに異なりうる値（ブランチ名、マージ方式、ラベル、検査のコマンド、仕様と設計文書の置き場所）を、差し込み点の名前で参照する。
差し込み点の一覧とデフォルトは、[開発プロセスの設定](skills/spec-first-workflow/references/process-settings.md)にある。
写した後に `import-skills` が値で置き換えるので、利用するリポジトリの skill に差し込み点は残らない。

デフォルトのマージ方式（merge commit で、件名と本文を Pull Request のタイトルと説明にする）は、リポジトリの設定で合わせる。

```sh
gh api -X PATCH repos/<所有者>/<リポジトリ> -F allow_merge_commit=true \
  -f merge_commit_title=PR_TITLE -f merge_commit_message=PR_BODY
```
