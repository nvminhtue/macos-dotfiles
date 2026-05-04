# aliases.zsh — sourced from zshrc

# Listing
alias ls='ls -G'
alias ll='ls -lah'
alias la='ls -A'

# Safer defaults
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# Git
alias g='git'
alias gs='git status'
alias gd='git diff'
alias gco='git checkout'
alias gcm='git commit -m'
alias gp='git push'
alias gl='git pull'
alias glog='git log --oneline --graph --decorate -20'

# Dotfile shortcuts
alias dot='cd ${DOTFILE_DIR:-$HOME/Project/Personal/dotfile/tyson-dotfile}'
alias dotedit='code ${DOTFILE_DIR:-$HOME/Project/Personal/dotfile/tyson-dotfile}'

# Brew helpers
alias brewup='brew update && brew upgrade && brew cleanup'
alias bdump='brew bundle dump --file=${DOTFILE_DIR:-$HOME/Project/Personal/dotfile/tyson-dotfile}/Brewfile.dump --force'

# Quick reload
alias reload='exec zsh'

# Show full path
alias path='echo -e ${PATH//:/\\n}'
