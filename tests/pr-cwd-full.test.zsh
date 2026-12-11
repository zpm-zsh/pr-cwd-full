#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-cwd-full

root="$(mktemp -d)"
trap 'command rm -rf "$root"' EXIT
root="${root:A}"
HOME="$root/home/u"
command mkdir -p "$HOME/projects/app" "$root/a/b/c/d"

function show() { cd -q "$1"; run_hooks 0; plain "$pr_cwd_full"; }

assert_eq ' ~' "$(show $HOME)" 'home is ~'
assert_eq ' ~/projects/app' "$(show $HOME/projects/app)" 'home prefix shortened, short path'
assert_eq ' /usr/bin' "$(show /usr/bin)" 'absolute path'
assert_eq ' …/b/c/d' "$(show $root/a/b/c/d)" 'truncated to 3 components with the ellipsis'
assert_eq ' /usr/bin' "$(show /usr/bin)" 'a path shorter than the depth is not truncated'

PR_CWD_FULL_DEPTH=2
assert_eq ' …/c/d' "$(show $root/a/b/c/d)" 'PR_CWD_FULL_DEPTH set after load'

PR_CWD_FULL_DEPTH=0
assert_eq " $root/a/b/c/d" "$(show $root/a/b/c/d)" 'depth 0 disables truncation'

PR_CWD_FULL_DEPTH=bad
assert_eq ' …/b/c/d' "$(show $root/a/b/c/d)" 'non-numeric depth falls back to 3'

PR_CWD_FULL_DEPTH=3
PR_CWD_FULL_ELLIPSIS='...>'
assert_eq ' ...>b/c/d' "$(show $root/a/b/c/d)" 'PR_CWD_FULL_ELLIPSIS set after load'

PR_CWD_FULL_ELLIPSIS='%'
assert_match '^ %b/c/d$' "$(show $root/a/b/c/d)" 'a literal % in the ellipsis is shown'

harness_finish
