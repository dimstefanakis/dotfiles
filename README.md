# dotfiles

Personal dotfiles with a safe, plug-and-play installer.

## What’s included
- zsh: `~/.config/zsh/{.zshrc,.zprofile,.zshenv}`
- git: `~/.config/git/config`
- Starship: `~/.config/starship.toml`
- tmux: `~/.config/tmux/tmux.conf`
- tmux local: `~/.config/tmux/tmux.conf.local` (linked to `~/.tmux.conf.local`)
- fish: `~/.config/fish/config.fish`
- oh-my-fish: `~/.config/omf/` (after install)
- Neovim: `~/.config/nvim/`
- LazyGit: `~/.config/lazygit/config.yml` (also linked to macOS path)
- Ghostty: `~/.config/ghostty/config` (also linked to macOS path)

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
`.config/` holds all canonical configs.
The installer links legacy paths (e.g. `~/.zshrc`, `~/.gitconfig`, `~/.tmux.conf`)
to their equivalents under `.config/`. On macOS it also links Ghostty and LazyGit
to their `~/Library/Application Support/...` paths.
