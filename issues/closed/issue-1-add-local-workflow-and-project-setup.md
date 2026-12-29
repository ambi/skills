---
title: ローカルの作業記録と新規プロジェクトの初期化を使えるようにする
labels: [kind:docs, priority:p2, risk:low]
status: done
---

## 動機

作業用の GitHub リポジトリを持たない、または手元だけで作業したい場合にも、作業を記録して再開できるようにしたい。新規プロジェクトでも同じ進め方を使いたい。

## 対象範囲

- GitHub issue とローカルの ローカル issue を選ぶ手順、着手、引き継ぎ、完了。
- 既存の skills を取り込み、AGENTS.md と mise.toml を用意する skill。

## 対象外

- GitHub リポジトリや CI の新設、アプリケーションの生成。

## 完了条件

- [x] 手元だけで ローカル issue を作り、ファイルを指定して再開し、結果と完了状態を残せる。
- [x] GitHub issue から PR を出す流れ、PR なしで一つまたは複数のブランチを取り込む流れをたどり、記録と検査の重複や抜けがない。
- [x] 空のディレクトリに既存の skills と AGENTS.md、mise.toml を用意する手順をたどれる。

## 設計

作業の粒度と本文は共通にする。手元の記録は GitHub の起票前下書きとパスを分け、着手から完了まで同じファイルを使う。初期化は bin/skills、import-skills、repository-tooling に委ねられる手順を再利用する。

## 読み手

skills の利用者と、それを読んで作業・初期化するエージェント。

## 未解決の問い

なし。

## 作業記録

### 2026-10-20

- 成果物は `skills/new-issue/`、`skills/work-on-issue/`、`skills/init-project/`、`README.md` と関係する参照手順。
- GitHub issue から Pull Request を出す流れでは、Pull Request の前に集約検査を行い、説明に issue 番号を結ぶ。GitHub API には接続できず、起票と Pull Request の作成は手順の確認まで。
- Pull Request なしで一つ取り込む流れでは同じツリーの検査結果を再利用できること、二つ取り込む流れでは両方を含むツリーになり、最後に一度検査することを確認した。ツリーは一時リポジトリで作った。
- 一時ディレクトリで skills 8 件の取り込み、mise の雛形の読み込み、ローカル issue の検索と Git での除外を確認した。skill の形式と相対リンク、アンカーも確認した。
