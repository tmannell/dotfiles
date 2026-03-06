# dotfiles

Personal configuration files for new server/machine setup.

## Files

| File | Destination |
|---|---|
| `bashrc` | `~/.bashrc` |
| `screenrc` | `~/.screenrc` |
| `vim/vimrc` | `~/.vimrc` |
| `vim/colors/Tomorrow-Night.vim` | `~/.vim/colors/Tomorrow-Night.vim` |

## Install

Clone the repo:

```bash
git clone https://github.com/<your-username>/.dotfiles.git ~/.dotfiles
```

Copy the files:

```bash
cp ~/.dotfiles/bashrc ~/.bashrc
cp ~/.dotfiles/screenrc ~/.screenrc
cp ~/.dotfiles/vim/vimrc ~/.vimrc
mkdir -p ~/.vim/colors
cp ~/.dotfiles/vim/colors/Tomorrow-Night.vim ~/.vim/colors/
```

Reload bash:

```bash
source ~/.bashrc
```

## Notes

- **bashrc** has three prompt options — production (red, default), development (blue), and personal (green/yellow). Uncomment the one you want in the `if [ "$color_prompt" = yes ]` block.
- **vimrc** uses the Tomorrow-Night colorscheme — the `.vim` file is included in this repo.
- Install `vim` and `screen` if not already present: `sudo apt install vim screen`
