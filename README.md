# skills

エージェント向けの skills と、開発の判断に使う文書である。
特定の言語、タスクランナー、インターフェース定義言語に依存しない内容を置く。

| 置き場所 | 内容 | 使い方 |
| --- | --- | --- |
| [`new-issue`](skills/new-issue/SKILL.md) | 作業を issue として登録する | リポジトリに写す |
| [`triage-issues`](skills/triage-issues/SKILL.md) | open の issue 全体を見直し、次に着手する issue を選んで着手できる状態に整える | リポジトリに写す |
| [`work-on-issue`](skills/work-on-issue/SKILL.md) | issue の着手から完了まで進める | リポジトリに写す |
| [`end-work`](skills/end-work/SKILL.md) | 済んだ変更をコミットし、直接取り込みか Pull Request の作成まで進めて作業を終える | リポジトリに写す |
| [`docs/development/`](docs/development/README.md) | 仕様、設計、実装、テストの判断に使う規則。写した先の `AGENTS.md` から参照する | 使うものをリポジトリに写す |
| [`docs/http-api.md`](docs/http-api.md) | HTTP API の設計規則の雛形 | HTTP API を公開するリポジトリだけに写す |
| [`setup-repo`](skills/setup-repo/SKILL.md) | リポジトリへの導入と更新、開発ツールや CI の整備と監査 | ユーザー単位でリンクする |

写したファイルは編集せずに使い、写した先だけの違いは別の場所に書く。

## 導入

`setup-repo` は、エージェントがユーザー単位で読む skills ディレクトリから、このリポジトリの clone にリンクする。`~/.agents/skills/` を使う例を示す。

```sh
git clone https://github.com/ambi/skills.git "$HOME/src/skills"
mkdir -p "$HOME/.agents/skills"
ln -s "$HOME/src/skills/skills/setup-repo" "$HOME/.agents/skills/setup-repo"
```

リポジトリへの導入は `setup-repo` に頼む。たとえば「`setup-repo` で `example-app` の Git リポジトリを用意して。作業は手元で管理する」と伝える。既存のリポジトリにも使える。
リンクしていなければ、clone の `skills/setup-repo/SKILL.md` をエージェントに読ませて同じように頼む。

## 更新

導入済みのリポジトリでは、`setup-repo` に「上流の更新を取り込んで」と頼む。
エージェントは、未編集のファイルを上流の最新で置き換え、編集済みのファイルは、固有の内容を別の場所へ移してから置き換える。手順は[上流の更新](skills/setup-repo/references/upstream-update.md)にある。
導入先に同じ主題の開発文書がすでにあれば上書きせず、導入先の文書を使う。

## 設定

skills と開発文書には、どのリポジトリにも当てはまる手順、動作のデフォルト、規則だけを書いてある。写した先では編集せず、違うところを `AGENTS.md` と、そこから参照する固有の文書に書く。

| `AGENTS.md` に書くもの | 例 |
| --- | --- |
| 作業ごとの参照先 | 振る舞いを変えるときに従う文書 |
| コマンド | テストと lint の実行方法 |
| skill のデフォルトと違うところ | 取り込み方法、開発記録の言語 |

| 固有の文書に書くもの | 例 |
| --- | --- |
| どの作業にも効く開発の規則 | 規範 ID を引用する書き方、時刻の作り方 |
| 場面が限られる規則や手順 | 仕様の置き場所と生成、テスト用のデータベース |

違いがない項目は書かない。項目とデフォルトの一覧は[初回のセットアップ](skills/setup-repo/references/initial-setup.md)に、`AGENTS.md` の雛形は[ここ](skills/setup-repo/assets/AGENTS.md)にある。

GitHub で merge commit を使う場合の設定例を示す。件名の初期値には PR のタイトルを使い、本文はマージ時に短い取り込みメッセージを入力する。

```sh
gh api -X PATCH repos/<所有者>/<リポジトリ> -F allow_merge_commit=true \
  -f merge_commit_title=PR_TITLE -f merge_commit_message=BLANK
```

## 作業の記録先

issue は、プロジェクトが使う外部サービス（リモート issue）か、手元の Markdown ファイル（ローカル issue）で管理する。
ソフトウェアの変更に限らず、運用、設計、企画、資料、WBS も扱う。

ローカル issue は `issues/open/issue-42-add-ci-checks.md` のような名前で、[issue の本文の形式](skills/new-issue/references/issue-body.md)に沿って書く。「`work-on-issue` で `issue-42` に着手して」と頼める。完了や取りやめで `closed/` に移った後も同じ番号で参照できる。

「次に着手できる issue を見せて」と頼むと、エージェントが `new-issue` に含まれるスクリプトで調べる。自分で実行する場合も、skills を写したリポジトリなら追加の導入は要らない。

```sh
sh .agents/skills/new-issue/scripts/local-issues.sh ready
```

このスクリプトの `show <番号>` は親子と依存を、`check` は形式の問題を表示する。このリポジトリでは `sh tests/local-issues-test.sh` でスクリプトを検査する。

`new-issue <作業>` の管理先のデフォルトは `origin` のリポジトリの issue で、`origin` がなければローカルになる。リモートが管理先なら、起票前に `issues/drafts/` に確認用の Markdown を作る。エディターで確認・編集し、`new-issue publish issue-43` で起票する。下書きは Git から除外し、起票したら下書きを削除する。[記録先の選び方](skills/new-issue/SKILL.md#記録先を選ぶ)

| 内容 | 置き場所 |
| --- | --- |
| 概要、背景、完了チェックリスト、対象外、起票時の簡単な設計と着手時の具体化 | issue |
| 分割した成果の親子関係と、先に終える必要がある issue | 採用している issue 管理先の親子関係と依存関係 |
| 進捗 | issue の状態欄で全体の状態を示し、完了チェックリストで確認済みの項目を示す |
| レビューに必要な変更の要約、仕様影響、検証 | Pull Request の説明 |
| 履歴に残す変更の内容と理由 | [取り込みコミットのメッセージ](skills/end-work/references/commit.md#取り込みコミットのメッセージ) |
| 運用作業の実施記録、リポジトリの外に置いた成果物へのリンクと要約 | issue のコメント |
| 完了後も有効な結論（仕様、設計、判断） | リポジトリの現在状態の文書 |

issue と Pull Request は作業の履歴であり、現在の仕様と設計の一次情報源にはしない。

## 変更の取り込み

`end-work` で、必要なコミットから取り込みまで進める。引数を省くと、そのリポジトリの取り込み方法に従う。

| 入力 | 行うこと |
| --- | --- |
| `end-work` | 取り込み方法が Pull Request なら `end-work pr`、直接取り込みなら `end-work push` と同じ |
| `end-work commit` | コミットまで |
| `end-work merge` | 手元の基準ブランチへのマージと検査まで。push はしない |
| `end-work push` | 基準ブランチへマージして検査し、push する。完了条件がそろった issue を閉じる |
| `end-work pr` | Pull Request を作る |
