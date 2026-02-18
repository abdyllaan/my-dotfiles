# if status is-interactive
#     # Commands to run in interactive sessions can go here
# end
# ============================
# PATH & BASE SETTINGS
# ============================
set -Ux PATH $HOME/.local/bin $HOME/.cargo/bin $PATH
set fish_greeting
set -x TERM xterm-256color
set -Ux EDITOR nvim
set -Ux VISUAL nvim

# ============================
# PROMPT: Starship
# ============================
starship init fish | source

# ============================
# Zoxide
# ============================
zoxide init fish | source
alias cd="z"
alias ff='fzf --preview "bat --style=numbers --color=always {}"'
alias fdz='fd -t d | fzf'
# alia

# tampilan fzf (clean, modern)
set -Ux FZF_DEFAULT_OPTS "\
--height=40% \
--layout=reverse \
--border \
--prompt='❯ ' \
--pointer='▶' \
--marker='✓'"
# ============================
# EZA (ls replacement)
# ============================
# alias ls="eza --icons --group-directories-first"
# alias ll="eza -l --icons --group-directories-first"
# alias la="eza -la --icons --group-directories-first"
# alias tree="eza --tree --icons"

if command -q lsd
    alias ls="lsd --icon=auto --group-directories-first"
    alias ll="lsd -l --icon=auto --group-directories-first"
    alias la="lsd -la --icon=auto --group-directories-first"
    alias tree="lsd --tree --icon=auto"
end

# ============================
# Trash-cli
# ============================
alias rm="trash-put"
alias rt="trash-list"
alias rr="trash-restore"
alias rc="trash-empty"

# ============================
# FZF
# ============================
set -Ux FZF_DEFAULT_COMMAND 'fd --hidden --exclude .git'
set -Ux FZF_CTRL_T_COMMAND $FZF_DEFAULT_COMMAND

bind \cf fzf-file-widget
bind \cr fzf-history-widget

# ============================
# BAT (cat replacement)
# ============================
alias cat="bat --theme=Nord --style=plain"

# ============================
# FEDORA (DNF) ALIASES
# ============================
alias di="sudo dnf install"
alias dr="sudo dnf remove"
alias ds="dnf search"
alias dinfo="dnf info"
alias fucking="sudo dnf"
abbr fi "fucking install -y"
abbr fu "fucking update -y"
alias du="sudo dnf upgrade --refresh"
alias dclean="sudo dnf clean all"
alias dauto="sudo dnf autoremove"

# Friendly
alias update="sudo dnf upgrade --refresh"
alias clean="sudo dnf clean all"

# ============================
# GIT ALIASES
# ============================
alias g="git"
alias ga="git add ."
alias gs="git status"
alias gcm="git commit -m"
alias gp="git push"
alias gl="git pull"
alias gco="git checkout"
alias gb="git branch"
alias gd="git diff"
alias gc="git clone"
alias gundo='git reset --soft HEAD~1'

# ============================
# NIX
# ============================
abbr -a nix-icons 'update-desktop-database ~/.local/share/applications'

########################################
# Nix basic
########################################
abbr -a ns nix shell
abbr -a nr nix run
abbr -a nb nix build
abbr -a nd nix develop

########################################
# Flakes
########################################
abbr -a nf nix flake
abbr -a nfu nix flake update
abbr -a nfs nix flake show
abbr -a nfc nix flake check

########################################
# Home Manager
########################################
abbr -a hm home-manager
abbr -a hms home-manager switch
abbr -a hmb home-manager build
abbr -a hmg home-manager generations

########################################
# Edit Nix files (Neovim)
########################################
abbr -a nixe nvim ~/.config/nix/nix.conf

abbr -a hme nvim ~/.config/home-manager/home.nix
abbr -a hmf nvim ~/.config/home-manager/flake.nix
abbr -a hmd nvim ~/.config/home-manager

########################################
# Quick edit + apply
########################################
abbr -a 'hms!' 'nvim ~/.config/home-manager/home.nix; home-manager switch --flake .'

########################################
# Cleanup
########################################
alias nix-clean='nix-collect-garbage -d'
alias nix-gc='nix store gc'

# ============================
# TAILSCALE
# ============================
alias ts="sudo tailscale"
alias ts-up="sudo tailscale up --accept-routes"
alias ts-down="tailscale down"
alias ts-status="tailscale status"
alias ts-logout="sudo tailscale logout"

# ============================
# QUALITY OF LIFE
# ============================
alias v="nvim ."
alias n="nvim"
alias c="clear"
