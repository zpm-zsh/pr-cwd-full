#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

: ${PR_CWD_FULL_DEPTH:=3}
: ${PR_CWD_FULL_ELLIPSIS:='…/'}

typeset -g pr_cwd_full=''

function _pr_cwd_full() {
  local depth=$PR_CWD_FULL_DEPTH ellipsis='' path_fmt='%~'

  [[ $depth == <-> ]] || depth=3

  if (( depth > 0 )); then
    path_fmt="%${depth}~"
    [[ "${(%):-%($(( depth + 1 ))~.1.0)}" == 1 ]] && ellipsis="${PR_CWD_FULL_ELLIPSIS//\%/%%}"
  fi

  pr_cwd_full=" %{${c[blue]}${c[bold]}%}${ellipsis}${path_fmt}%{${c[reset]}%}"
}

autoload -Uz add-zsh-hook
add-zsh-hook chpwd _pr_cwd_full
add-zsh-hook precmd _pr_cwd_full
_pr_cwd_full
