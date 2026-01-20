export JAVA_HOME=/Library/Java/JavaVirtualMachines/zulu-11.jdk/Contents/Home
export ANDROID_HOME=$HOME/Library/Android/sdk
export PATH=$PATH:$ANDROID_HOME/emulator
export PATH=$PATH:$ANDROID_HOME/platform-tools
export PATH=$HOME/.local/bin:$PATH


export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
export PATH="/opt/homebrew/opt/ruby/bin:$PATH"

# pnpm (disabled to prefer Homebrew /opt/homebrew/bin)
# export PNPM_HOME="/Users/dimitrisstefanakis/Library/pnpm"
# if [[ ":$PATH:" != *":$PNPM_HOME:"* ]]; then
#   export PATH="$PNPM_HOME:$PATH"
# fi
# pnpm end
. "/Users/dimitrisstefanakis/.deno/env"
# Added by LM Studio CLI (lms)
export PATH="$PATH:/Users/dimitrisstefanakis/.cache/lm-studio/bin"
export JAVA_HOME=$(/usr/libexec/java_home -v 17)

# The next line updates PATH for the Google Cloud SDK.
if [ -f '/Users/dimitrisstefanakis/google-cloud-sdk/path.zsh.inc' ]; then . '/Users/dimitrisstefanakis/google-cloud-sdk/path.zsh.inc'; fi

# The next line enables shell command completion for gcloud.
if [ -f '/Users/dimitrisstefanakis/google-cloud-sdk/completion.zsh.inc' ]; then . '/Users/dimitrisstefanakis/google-cloud-sdk/completion.zsh.inc'; fi
export PATH="$HOME/.gem/ruby/3.4.0/bin:$PATH"

alias claude="/Users/dimitrisstefanakis/.claude/local/claude"

# opencode
export PATH=/Users/dimitrisstefanakis/.opencode/bin:$PATH

# Added by Antigravity
export PATH="/Users/dimitrisstefanakis/.antigravity/antigravity/bin:$PATH"
export PATH=$PATH:$HOME/.maestro/bin

# bun completions
[ -s "/Users/dimitrisstefanakis/.bun/_bun" ] && source "/Users/dimitrisstefanakis/.bun/_bun"

# Starship prompt
command -v starship >/dev/null && eval "$(starship init zsh)"
