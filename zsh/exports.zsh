# exports.zsh — environment variables, sourced from zshrc

export EDITOR="${EDITOR:-vim}"
export VISUAL="${VISUAL:-$EDITOR}"
export LANG=en_US.UTF-8
export LC_ALL=en_US.UTF-8

# Less
export LESS='-R -F -X'
export PAGER=less

# XDG-ish
export XDG_CONFIG_HOME="${XDG_CONFIG_HOME:-$HOME/.config}"
export XDG_DATA_HOME="${XDG_DATA_HOME:-$HOME/.local/share}"

# Bigger Node heap by default
# export NODE_OPTIONS="--max-old-space-size=4096"

# Suppress macOS Catalina+ "default shell is zsh" notice
export BASH_SILENCE_DEPRECATION_WARNING=1

# Add user bin to PATH
export PATH="$HOME/.local/bin:$PATH"
