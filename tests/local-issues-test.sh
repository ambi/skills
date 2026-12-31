#!/bin/sh
# skills/new-issue/scripts/local-issues.sh の振る舞いを確かめる。
# 使い方: sh tests/local-issues-test.sh （別の sh で試すなら SH=dash sh tests/local-issues-test.sh）
set -u

root=$(cd "$(dirname "$0")/.." && pwd)
script=$root/skills/new-issue/scripts/local-issues.sh
SH=${SH:-sh}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
failures=0

fail() {
  printf 'NG %s\n' "$1"
  printf '%s\n' "$out" | sed 's/^/   | /'
  failures=$((failures + 1))
}
has() { printf '%s\n' "$out" | grep -qF -- "$2" || fail "$1: 「$2」がない"; }
lacks() { if printf '%s\n' "$out" | grep -qF -- "$2"; then fail "$1: 「$2」がある"; fi; }
exits() { [ "$code" -eq "$2" ] || fail "$1: 終了コードが ${code}（期待は ${2}）"; }
run() { out=$("$SH" "$script" -d "$dir" "$@" 2>&1); code=$?; }

# 記録を作る。issue <置き場所からのパス> <追加のメタデータ> [本文]
issue() {
  mkdir -p "$(dirname "$dir/$1")"
  {
    printf -- '---\ntitle: T %s\n' "$(basename "$1" .md)"
    printf '%b' "$2"
    printf -- '---\n%s\n' "${3-$full}"
  } >"$dir/$1"
}

full='## 概要
x

## 背景
x

## 完了チェックリスト
- [ ] x

## 対象外
なし

## 設計
なし

## 未決定事項
なし'

dir=$tmp/ready
issue closed/issue-1-done.md 'status: done\n' '## 完了チェックリスト
- [x] x'
issue closed/issue-2-cancelled.md 'status: cancelled\n'
issue open/issue-3-low.md 'labels: [kind:tooling, priority:p3]\nstatus: ready\n'
issue open/issue-4-high.md 'labels: [kind:tooling, priority:p1]\nstatus: ready\nblocked-by: [issue-1]\n'
issue open/issue-5-blocked.md 'status: ready\nblocked-by: [issue-1, issue-3]\n'
issue open/issue-6-remote.md 'status: ready\nblocked-by: [https://github.com/example/p/issues/42]\n'
issue open/issue-7-cancelled-dep.md 'status: ready\nblocked-by: [issue-2]\n'
issue open/issue-8-draft.md 'status: draft\n'
issue open/issue-9-none.md 'status: ready\nparent: issue-3\n'
issue closed/issue-10-moved.md 'status: done\nissue-url: https://github.com/example/p/issues/43\n'
issue open/issue-11-moved-ready.md 'status: ready\nissue-url: https://github.com/example/p/issues/44\n'
issue open/issue-12-moved-dep.md 'status: ready\nblocked-by: [issue-10]\n'
issue open/issue-13-urgent.md 'labels: [kind:bugfix, priority:p0]\nstatus: ready\n'
issue open/issue-14-next.md 'labels: [kind:tooling, priority:p2, next]\nstatus: ready\n'
issue open/issue-15-not-next.md 'labels: [group:next-release, priority:p2]\nstatus: ready\n'

run ready
exits ready 0
has ready 'issue-4'
has ready 'issue-3'
has ready 'issue-13  p0  '
has ready 'issue-14  p2 next  '
has ready 'issue-15  p2  '
lacks ready 'issue-5'
lacks ready 'issue-8'
lacks ready 'issue-11'
order=$(printf '%s\n' "$out" | sed '/要確認/,$d' | grep -o '^issue-[0-9]*' | tr '\n' ' ')
[ "$order" = 'issue-13 issue-14 issue-4 issue-15 issue-3 issue-9 ' ] || fail "ready の順序: $order"
check_part=$(printf '%s\n' "$out" | sed -n '/要確認/,$p' | grep -o '^issue-[0-9]*' | tr '\n' ' ')
[ "$check_part" = 'issue-6 issue-7 issue-12 ' ] || fail "要確認: $check_part"

run show 3
exits show 0
has show '子: issue-9'
has show 'blocking: issue-5'
run show issue-5
has show 'blocked by: issue-1 (done), issue-3 (ready)'
run show 9
has show '親: issue-3 (ready)'
run show 99
exits 'show の存在しない番号' 1

dir=$tmp/ok
issue open/issue-1-ok.md 'labels: [kind:docs]\nstatus: ready\n' "$full

## 読み手
x"
issue closed/issue-2-done.md 'status: done\n' '## 背景
x

## 完了チェックリスト
- [x] x'
issue open/issue-3-writing.md 'status: writing\n' ''
run check
exits '問題のない check' 0

dir=$tmp/ng
issue open/issue-1-missing.md 'labels: [kind:bugfix]\nstatus: ready\n' '## 概要
x

```markdown
## 背景
```'
issue open/issue-2-place.md 'status: done\n'
issue closed/issue-3-unchecked.md 'status: done\n' '## 完了チェックリスト
- [ ] x'
issue open/issue-4-ref.md 'status: ready\nparent: issue-50\nblocked-by: [issue-51]\n'
issue open/issue-5-dup.md 'status: ready\n'
issue closed/issue-5-dup.md 'status: cancelled\n'
issue drafts/issue-6-draft.md 'publish-to: u\n' '## 概要
x'
: >"$dir/open/issue-7-empty.md"
issue drafts/issue-8-published.md 'publish-to: u\nissue-url: u/issues/1\n' '## 概要
x'
run check
exits '問題のある check' 1
has check 'open/issue-1-missing.md: 節がない: 背景'
has check 'open/issue-1-missing.md: 節がない: 現状'
has check 'open/issue-1-missing.md: 節がない: 期待する状態'
lacks check 'open/issue-1-missing.md: 節がない: 概要'
has check 'open/issue-2-place.md: status が done なのに open/ にある'
has check 'closed/issue-3-unchecked.md: done なのに未チェックの項目がある'
has check 'open/issue-4-ref.md: parent の issue-50 がない'
has check 'open/issue-4-ref.md: blocked-by の issue-51 がない'
has check 'issue-5 が複数ある'
has check 'drafts/issue-6-draft.md: 節がない: 背景'
has check 'open/issue-7-empty.md: メタデータがない'
has check 'drafts/issue-8-published.md: 起票済みの下書きが残っている'
lacks check 'drafts/issue-8-published.md: 節がない'

# -d を省くと、追加の worktree からも主作業ツリーの issues/ を使う
repo=$tmp/repo
git init -q "$repo"
dir=$repo/issues
issue open/issue-1-main.md 'status: ready\n'
git -C "$repo" -c user.name=t -c user.email=t@example.invalid commit -q --allow-empty -m init
git -C "$repo" worktree add -q "$tmp/wt" 2>/dev/null
out=$(cd "$tmp/wt" && "$SH" "$script" ready 2>&1)
has worktree 'issue-1'

[ "$failures" -eq 0 ] && echo "OK" || { echo "失敗 $failures 件"; exit 1; }
