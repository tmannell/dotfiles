# dotfiles

Personal configuration files for new server/machine setup.

## Files

| File | Destination |
|---|---|
| `bashrc` | `~/.bashrc` |
| `screenrc` | `~/.screenrc` |
| `vim/` | `~/.vim/` (includes `vimrc` and `colors/`) |

## Install

Install dependencies:

```bash
sudo apt install vim screen
```

Clone the repo:

```bash
git clone https://github.com/<your-username>/.dotfiles.git ~/.dotfiles
```

Create symlinks:

```bash
ln -sf ~/.dotfiles/bashrc ~/.bashrc
ln -sf ~/.dotfiles/screenrc ~/.screenrc
ln -sf ~/.dotfiles/vim ~/.vim
```

Ensure `.bashrc` is sourced on login:

```bash
echo 'if [ -f "$HOME/.bashrc" ]; then . "$HOME/.bashrc"; fi' >> ~/.profile
```

Reload bash:

```bash
source ~/.bashrc
```

## Notes

- **bashrc** has three prompt options — production (red, default), development (blue), and personal (green/yellow). Uncomment the one you want in the `if [ "$color_prompt" = yes ]` block.
- **vimrc** uses the Tomorrow-Night colorscheme included in `vim/colors/`.
