# dotfiles

Personal dotfiles with a safe, plug-and-play installer.

## What’s included
- zsh: `.zshrc`, `.zprofile`, `.zshenv`
- git: `.gitconfig`
- tmux: `.tmux.conf`
- Neovim: `~/.config/nvim/`
- LazyGit: `~/Library/Application Support/lazygit/config.yml`
- Ghostty: `~/Library/Application Support/com.mitchellh.ghostty/config` (macOS)

## Install
Dry run (default):

```bash
./install.sh
```

Apply symlinks (backs up existing files first):

```bash
./install.sh --apply
```

Backups are stored in `~/.dotfiles-backup/<timestamp>/`.

## Layout
`home/` mirrors paths under `$HOME` for classic dotfiles.
`.config/` holds XDG-style configs (e.g. `nvim`, `ghostty`).
On macOS, `ghostty/config` is also linked to `~/Library/Application Support/com.mitchellh.ghostty/config`.
