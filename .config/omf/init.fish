# Oh My Fish user init
# Starship prompt (interactive shells only)
if status is-interactive
  if type -q starship
    starship init fish | source
  end
end
