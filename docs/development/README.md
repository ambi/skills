# 開発文書

仕様、設計、実装、テストの判断に使う規則の索引である。
どの作業でどの文書を読むかは、リポジトリの `AGENTS.md` の「作業ごとの参照先」が示す。

## 変更の進め方

- [仕様先行の開発ワークフロー](workflow.md)：振る舞いを変える作業の順序と、必要な証拠
- [既存コードの変更](existing-code.md)：振る舞いを保つ変更、特性化テスト、仕様の書き起こし
- [製品と外部制約の調査](product-comparison.md)：製品の振る舞いを決める前に比べる項目
- [仕様の漏れと分類](unspecified-behavior.md)：仕様にない振る舞いの扱い
- [変更の記録](change-record.md)：仕様影響の宣言
- [issue の分類](issue-labels.md)：ラベルの語彙と選び方

## 設計とコード

- [モジュールの境界](module-boundaries.md)：境界を選ぶ手順と、モジュール間でのモデルの扱い
- [モジュールの設計](module-design.md)：型、依存、作用、失敗の設計
- [コーディングスタイル](coding-style.md)：コードを書くときとレビューするときの基準
- [依存の選び方](dependencies.md)：ライブラリやツールを追加するときと外すときの基準

## テスト

- [テスト方針](testing.md)：テストの水準、主要ユースケース、テストダブル
- [HTTP と配線のテスト](testing-http.md)、[外部契約のテスト](testing-external-contracts.md)：対象ごとの規則
- [追加検査](testing-exploration.md)：プロパティテスト、ファジング、ミューテーションテストの採否
