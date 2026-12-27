# skills

エージェント向けの skills である。
リポジトリごとに使う作業の skills と、複数のリポジトリで使える skills を置く。

## issue の作業の skills

作業はプロジェクトが採用している issue 管理先で進める。リモートの管理先がまだないときや手元だけで進める作業には、Markdown のローカル issue を使える。
作業はソフトウェアの変更に限らず、運用、設計、企画、資料、WBS を含む。
一つの issue にまとめる範囲は、[規模と分割の基準](skills/new-issue/SKILL.md#3-規模と分割を決める)に従う。
ソフトウェアの変更は[仕様先行の開発ワークフロー](docs/spec-first-workflow/README.md)に従って進める。実装前の仕様確認と実装後の文書更新は、[ソフトウェアの変更](skills/work-on-issue/references/software-change.md)の手順に含む。設計、実装、レビューでは[設計とコードの判断基準](docs/design-guidelines/README.md)を参照する。
特定の言語、タスクランナー、インターフェース定義言語に依存しない内容だけを置く。
利用するリポジトリへ写す雛形であり、写した後はそのリポジトリが所有する（[導入](#導入)）。

| skill | 使う場面 |
| --- | --- |
| [`new-issue`](skills/new-issue/SKILL.md) | 作業をプロジェクトの issue 管理先に登録するとき。リモートの管理先への起票と、手元での記録に使う |
| [`work-on-issue`](skills/work-on-issue/SKILL.md) | issue の着手から完了まで。仕様や設計文書の更新、コミット、直接取り込み、Pull Request の作成にも使う |

## ユーザー単位の導入

| skill | 使う場面 |
| --- | --- |
| [`setup-repo`](skills/setup-repo/SKILL.md) | 新規リポジトリの用意、既存プロジェクトへの導入・更新、開発ツールや CI の整備・監査に使う |
| [`japanese-tech-writing`](skills/japanese-tech-writing/SKILL.md) | 日本語の技術文書を書く、推敲するとき |

二つを複数のリポジトリで使うには、エージェントがユーザー単位で読む skills ディレクトリから、このリポジトリの clone にリンクする。`~/.agents/skills/` を使う例を示す。すでに clone があれば、最初の行を省き、リンク先をその場所に合わせる。

```sh
git clone https://github.com/ambi/skills.git "$HOME/src/skills"
mkdir -p "$HOME/.agents/skills"
ln -s "$HOME/src/skills/skills/setup-repo" "$HOME/.agents/skills/setup-repo"
ln -s "$HOME/src/skills/skills/japanese-tech-writing" "$HOME/.agents/skills/japanese-tech-writing"
```

## 作業の記録先

外部サービスで管理する issue をリモート issue と呼ぶ。`AGENTS.md` の「リモート issue の管理先」に、普段使うサービスと対象プロジェクトを書く。作業ごとに起票先やローカルを指定することもできる。

手元で管理する場合は `.issues/local/L-42.md` のような Markdown ファイルに登録する。番号が分からなければ[タイトルや本文で探せる](skills/new-issue/references/local-issue.md#登録と重複探し)。「`work-on-issue` で `L-42` に着手して」と番号だけで頼める。外部の管理先へ移すなら「`L-42` をリモートに起票して」と頼む。起票後も `L-42` から同じ作業を参照でき、以後の進捗はリンク先に書く。

Markdown の記録を Git の履歴に残すかは、`AGENTS.md` の「ローカル issue の Git 管理」で `追跡する` または `追跡しない` を選ぶ。既存のリポジトリでは、すでにある設定や追跡状況に従う。

チームで共有する作業の記録は次の場所に置く。

| 内容 | 置き場所 |
| --- | --- |
| 動機、対象範囲、対象外、完了チェックリスト、起票時の簡単な設計と着手時の具体化 | issue |
| 分割した成果の親子関係と、先に終える必要がある issue | 採用している issue 管理先の親子関係と依存関係 |
| 進捗 | issue の状態欄で全体の状態を示し、完了チェックリストで確認済みの項目を示す |
| レビューに必要な変更の要約、仕様影響、検証 | Pull Request の説明 |
| 履歴に残す変更の内容と理由 | [取り込みコミットのメッセージ](skills/work-on-issue/references/change-summary.md#取り込みコミットのメッセージ)。直接取り込む場合も同じ形式にする |
| 運用作業の実施記録、リポジトリの外に置いた成果物へのリンクと要約 | issue のコメント |
| 完了後も有効な結論（仕様、設計、判断） | リポジトリの現在状態の文書 |

issue と Pull Request は作業の履歴であり、現在の仕様と設計の一次情報源にはしない。

issue、コミット、Pull Request の標準言語は、各リポジトリの `AGENTS.md` に「開発記録の言語」として書く。このリポジトリは日本語を使う。

変更の仕上げも `work-on-issue` の手順に含む。「コミットだけして」「コミットして main に取り込んで、作業ブランチを片付けて」「コミットして PR を出して」のように、必要な操作を頼む。issue を作らずに直した変更でも、[変更の仕上げ](skills/work-on-issue/references/finish-change.md)から同じ操作を使える。

## 導入

[setup-repo](skills/setup-repo/SKILL.md) をエージェントが使えるなら、対象を指定して導入を頼む。たとえば「`setup-repo` で `example-app` の Git リポジトリを用意して。作業は手元で管理する」と伝える。エージェントがディレクトリを作り、skills、`AGENTS.md`、`mise.toml` を用意して初回コミットまで進める。既存リポジトリへの導入にも使える。

`setup-repo` がまだ使えない場合は、[ユーザー単位の導入](#ユーザー単位の導入)に従う。今回だけ使うなら、clone の `skills/setup-repo/SKILL.md` をエージェントに読ませ、導入先を伝える。

`setup-repo` は、skills を `.agents/skills/` に、作業の skills が参照する開発文書を `docs/` に写し、導入先の設定とリンクを整える。取り込み元とコミットは `.agents/upstream.tsv` に記録する。以後は導入先のファイルとして編集できる。

`bin/skills add` は、導入先でも更新手順を使えるように `setup-repo` を同梱する。`japanese-tech-writing` を写すのは、skill 名か `--all` で指定した場合である。

開発ツールや CI の整備・監査だけなら、`setup-repo` の[開発ツールの整備と監査](skills/setup-repo/references/repository-tooling.md)から始められる。

## 上流の改善の取り込み

導入済みのリポジトリでは、同じ `setup-repo` に「上流の更新を取り込んで」と頼む。取り込む変更を選び、導入先の設定や編集に合わせて反映する。

差分だけを手元で確認する場合は、`.agents/upstream.tsv` のコミットから最新までの変更を見る。

```sh
git -C ~/src/skills pull --ff-only
~/src/skills/bin/skills diff --to <利用するリポジトリ>
```

出力は、写したものごとの上流の差分と、まだ写していない skill や開発文書である。
利用するリポジトリが書き換えた箇所は含まない。

## 差し込み点

skills は、リポジトリごとに異なりうる値（ブランチ名、マージ方式、ラベル、検査のコマンド、仕様と設計文書の置き場所）を、差し込み点の名前で参照する。
差し込み点の一覧とデフォルトは、[開発プロセスの設定](docs/spec-first-workflow/references/process-settings.md)にある。
写した後に `setup-repo` が値で置き換えるので、利用するリポジトリの skill に差し込み点は残らない。

GitHub で merge commit を使う場合の設定例を示す。件名の初期値には PR のタイトルを使い、本文はマージ時に短い取り込みメッセージを入力する。

```sh
gh api -X PATCH repos/<所有者>/<リポジトリ> -F allow_merge_commit=true \
  -f merge_commit_title=PR_TITLE -f merge_commit_message=BLANK
```
