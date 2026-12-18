# Variables de entorno y PATH.

# ── Lenguajes ────────────────────────────────────────────────────
# java_home encuentra el JDK instalado (sea cual sea la versión)
export JAVA_HOME="$(/usr/libexec/java_home 2>/dev/null)"
export GEM_HOME="$HOME/.gem"
export GOPATH="$HOME/.go"

# ── fzf (colores oscuros) ────────────────────────────────────────
export FZF_DEFAULT_OPTS="--color=pointer:#ebdbb2,bg+:#3c3836,fg:#ebdbb2,fg+:#fbf1c7,hl:#8ec07c,info:#928374,header:#fb4934 --reverse"

# ── PATH: cuanto más arriba, más prioridad ───────────────────────
path=(
  "$HOME/bin"
  "$JAVA_HOME/bin"
  "$GEM_HOME/bin"
  "$GOPATH/bin"
  "$HOME/.cargo/bin"
  "/opt/homebrew/bin"
  "/usr/local/bin"
  "/usr/local/sbin"
  $path
)
typeset -U path   # quita duplicados
export PATH
