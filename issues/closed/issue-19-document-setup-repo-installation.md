---
title: README の導入を setup-repo に統一する
labels: [kind:docs, priority:p2, risk:low]
status: done
---

## 動機
README では setup-repo に頼む手順の後に手動コピーの手順が続き、両方必要に見える。

## 対象範囲
導入の入口と、初めて setup-repo をエージェントに読ませる方法の説明。

## 完了チェックリスト
- [x] setup-repo が読めるなら、そのまま導入を頼めると分かる。
- [x] setup-repo がまだ読めない場合の入口があり、CLI の詳細には初回手順からたどれる。

## 作業記録

- README の導入を `setup-repo` にそろえた。まだ読めない場合だけ、clone と skill ファイルの指定を案内する。
- CLI の詳細は初回のセットアップに置いた。参照リンクと、PR、直接取り込み、複数ブランチ取り込みの検査・記録の参照を確認した。
