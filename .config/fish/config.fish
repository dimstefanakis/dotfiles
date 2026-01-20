# Fish config
# Starship prompt (interactive shells only)
if status is-interactive
  # Ensure Homebrew paths are available (needed for starship, etc.)
  if test -x /opt/homebrew/bin/brew
    eval (/opt/homebrew/bin/brew shellenv)
  end
  if test -f ~/.config/omf/init.fish
    source ~/.config/omf/init.fish
  end
end
