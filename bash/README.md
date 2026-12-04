# bash

`bashrc` → `~/.bashrc`. Based on the Debian default, with a coloured prompt
that shows the current git branch.

Install: `install.sh --bash`. This also makes sure `~/.profile` sources
`~/.bashrc`, so login shells get the same setup.

## Prompt

There are three prompt colours in the `if [ "$color_prompt" = yes ]` block.
Uncomment the one that fits the machine:

| Option | Colours | Default |
|---|---|---|
| Production server | red user@host, blue path | yes |
| Development server | blue user@host and path | |
| Personal computer | green user, yellow host, red path | |

`parse_git_branch` adds `(branch)` in magenta at the end of the prompt.

## Aliases

- `ll`, `la`, `l`: `ls` shortcuts
- `alert`: desktop notification when a long command finishes, e.g.
  `sleep 10; alert`
