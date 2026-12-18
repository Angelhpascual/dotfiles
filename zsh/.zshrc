#!/usr/bin/env zsh
# ~/.zshrc — configuración de la terminal (zsh interactiva).
# Este archivo vive en ~/.dotfiles/zsh/.zshrc; ~/.zshrc es solo un enlace.

# Para depurar rendimiento: descomenta esta línea y ejecuta `zprof`
# zmodload zsh/zprof

# ── Opciones de zsh ──────────────────────────────────────────────
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_FCNTL_LOCK
setopt +o nomatch

# ── Zim (plugins) ────────────────────────────────────────────────
# Los plugins se listan en ~/.zimrc. La primera vez Zim se descarga e instala solo.
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets)
if [[ ! -e ${ZIM_HOME}/zimfw.zsh ]]; then
  curl -fsSL --create-dirs -o ${ZIM_HOME}/zimfw.zsh \
    https://github.com/zimfw/zimfw/releases/latest/download/zimfw.zsh
fi
if [[ ! ${ZIM_HOME}/init.zsh -nt ${ZIM_CONFIG_FILE:-${ZDOTDIR:-${HOME}}/.zimrc} ]]; then
  source ${ZIM_HOME}/zimfw.zsh init
fi
source ${ZIM_HOME}/init.zsh
ZSH_AUTOSUGGEST_USE_ASYNC=true
ZSH_HIGHLIGHT_MAXLENGTH=300

# ── Mis alias, variables y funciones ─────────────────────────────
source "$DOTFILES_PATH/zsh/.config/zsh/exports.zsh"
source "$DOTFILES_PATH/zsh/.config/zsh/aliases.zsh"
source "$DOTFILES_PATH/zsh/.config/zsh/functions.zsh"

# ── fzf: Ctrl+R busca en el historial, Ctrl+T busca archivos ─────
command -v fzf >/dev/null && source <(fzf --zsh)

# ── Prompt (starship, config en ~/.config/starship.toml) ─────────
eval "$(starship init zsh)"

# ── PATH extra ───────────────────────────────────────────────────
export PATH="$HOME/.local/bin:$PATH"
export PATH="$HOME/.antigravity/antigravity/bin:$PATH"
export PATH="$HOME/.opencode/bin:$PATH"

# ── NVM (lazy-load: solo se carga al usar nvm/node/npm/npx) ──────
export NVM_DIR="$HOME/.nvm"
nvm() { unset -f nvm node npm npx; [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"; [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"; nvm "$@"; }
node() { unset -f nvm node npm npx; [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"; node "$@"; }
npm() { unset -f nvm node npm npx; [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"; npm "$@"; }
npx() { unset -f nvm node npm npx; [ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"; npx "$@"; }

# ── Claude Code ──────────────────────────────────────────────────
export CLAUDE_CODE_EXPERIMENTAL_AGENT_TEAMS=1

# ── Secretos y herramientas opcionales (solo si existen) ─────────
[ -f "$HOME/.secrets" ] && source "$HOME/.secrets"      # API keys, NUNCA en git
[ -f "$HOME/.unity/env" ] && . "$HOME/.unity/env"       # Unity CLI
