# エージェント指示

## 作業ごとの参照先

編集やレビューの前に、変更の種類で読む文書を決め、触れる対象の文書を足す。

| 変更の種類 | 読む文書 |
| --- | --- |
| 今の仕様どおりに直す局所的な不具合修正 | [テスト方針](docs/development/testing.md)を読み、直す前に失敗するテストを書く。仕様か公開契約を変える、または認証、認可、テナント境界、暗号、保存データの移行に触れると分かったら、次の行に従う |
| 製品の振る舞いを変える（機能追加、上に当たらない不具合修正） | [開発ワークフロー](docs/development/workflow.md)に従い、実装前に仕様を更新する。コードを書く前に[コーディングスタイル](docs/development/coding-style.md)と[テスト方針](docs/development/testing.md)を読む |
| 振る舞いを保って製品のコードを変える（リファクタリング、性能改善） | [既存コードの変更](docs/development/existing-code.md)、[コーディングスタイル](docs/development/coding-style.md) |

製品のコードを変えたら、完了前に[変更の記録](docs/development/change-record.md)に従って仕様影響を宣言する。

次の対象に触れるなら、当たる行をすべて足す。

| 触れる対象 | 読む文書 |
| --- | --- |
| 型、ポート、作用、エラー | [モジュールの設計](docs/development/module-design.md) |
| モジュールの責務、公開範囲、依存、データ所有 | [モジュールの境界](docs/development/module-boundaries.md) |
| HTTP の入口、必須の依存の配線、イベントの payload、エラー応答 | [HTTP と配線のテスト](docs/development/testing-http.md) |
| 外部の標準や製品との連携、外部へ要求を送るクライアント | [外部契約のテスト](docs/development/testing-external-contracts.md) |
| ライブラリや開発ツールの追加と削除 | [依存の選び方](docs/development/dependencies.md) |

issue を起票するときは、[issue の分類](docs/development/issue-labels.md)からラベルを選ぶ。利用者から見える振る舞いを決める issue では、[製品と外部制約の調査](docs/development/product-comparison.md)に従って既存の製品と比べる。
