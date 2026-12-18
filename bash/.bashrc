# ~/.bashrc — por si alguna vez abres bash (tu shell principal es zsh).
export DOTFILES_PATH="$HOME/.dotfiles"
eval "$(/opt/homebrew/bin/brew shellenv)"
[ -f "$HOME/.secrets" ] && source "$HOME/.secrets"
