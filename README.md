# pr-cwd-full

Zsh prompt segment: the full working directory, `~` for `$HOME`, truncated to the last N components with a leading ellipsis. Alternative to [pr-cwd](https://github.com/zpm-zsh/pr-cwd). It uses prompt escapes only (`%~`, `%N~`), so there are no forks. The variable is `pr_cwd_full`.

```sh
PROMPT='$pr_cwd_full ...REST OF PROMPT'
```

Examples with the defaults: `~`, `~/projects/app`, `/etc/nginx`, `…/a/b/c` (for `/x/a/b/c`).
The home `~` counts as one component.

## Settings

Read on every prompt.

| Variable | Default | Description |
|---|---|---|
| `PR_CWD_FULL_DEPTH` | `3` | Trailing components to show; `0` means no truncation |
| `PR_CWD_FULL_ELLIPSIS` | `…/` | Text before a truncated path |

Glyphs: none (the default ellipsis is U+2026).

## Installation

Add `zpm load zpm-zsh/pr-cwd-full` to your `.zshrc`. Depends on [colors](https://github.com/zpm-zsh/colors).

## Tests

`PROMPT_BUILDER=/path/to/prompt-builder zsh tests/pr-cwd-full.test.zsh`
