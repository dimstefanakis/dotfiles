# Fish config
# Starship prompt (interactive shells only)
if status is-interactive
  if test -f ~/.config/omf/init.fish
    source ~/.config/omf/init.fish
  end
  if type -q starship
    starship init fish | source
  end
end
