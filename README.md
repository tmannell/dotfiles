# dotfiles

Personal configuration files for new server/machine setup.

## Parts

Each part has its own folder and README.

| Folder | Installs to | Flag |
|---|---|---|
| [`bash/`](bash/README.md) | `~/.bashrc` | `--bash` |
| [`screen/`](screen/README.md) | `~/.screenrc` | `--screen` |
| [`vim/`](vim/README.md) | `~/.vim/` | `--vim` |
| [`claude/`](claude/README.md) | `~/.claude/` (Claude Code workflow) | `--claude` |

## Install

Install dependencies:

```bash
sudo apt install vim screen
```

Clone the repo:

```bash
git clone https://github.com/<your-username>/dotfiles.git ~/.dotfiles
```

Run the install script:

```bash
~/.dotfiles/install.sh                 # everything
~/.dotfiles/install.sh --vim --claude  # only some parts
```

The script symlinks each file into place, so edits in the repo take effect
straight away. Any existing file it would replace is first renamed to
`<name>.bak.<timestamp>`; links already pointing here are left alone, so
re-running is safe. `--help` lists the flags.

Reload bash:

```bash
source ~/.bashrc
```
