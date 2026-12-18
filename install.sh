#!/usr/bin/env bash
# install.sh — deja un Mac nuevo con mi configuración.
#
# Uso (en un Mac recién estrenado):
#   git clone https://github.com/Angelhpascual/dotfiles.git ~/.dotfiles
#   ~/.dotfiles/install.sh
#
# Se puede ejecutar varias veces sin romper nada.

set -e
cd "$(dirname "$0")"

# 1. Herramientas de Apple (git, compiladores)
if ! xcode-select -p >/dev/null 2>&1; then
  echo "📦 Instalando Xcode Command Line Tools… cuando acabe, vuelve a ejecutar este script."
  xcode-select --install
  exit 0
fi

# 2. Homebrew
if ! command -v brew >/dev/null 2>&1; then
  echo "🍺 Instalando Homebrew…"
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
eval "$(/opt/homebrew/bin/brew shellenv)"

# 3. Programas y apps del Brewfile
echo "🍺 Instalando programas del Brewfile…"
brew bundle install --file=Brewfile || echo "⚠️  Algún paquete falló; revisa arriba y sigue."

# 4. Enlazar configuración con Stow
#    Cada carpeta (zsh, git…) se enlaza en tu carpeta personal.
#    Si ya existe un archivo con el mismo nombre, Stow se para y te avisa:
#    muévelo a otro sitio y vuelve a ejecutar.
PACKAGES="zsh bash git starship gh karabiner"
echo "🔗 Enlazando: $PACKAGES"
mkdir -p ~/.config/gh ~/.config/git
stow --restow --target="$HOME" $PACKAGES

# 5. Ajustes de macOS (Dock, Finder, teclado…)
read -r -p "🍏 ¿Aplicar ajustes de macOS (macos/defaults.sh)? [s/N] " answer
[[ "$answer" =~ ^[sS]$ ]] && bash macos/defaults.sh

# 6. Lo que NO está en este repo (a propósito)
cat <<'MSG'

✅ Listo. Abre una terminal nueva.

Falta lo que nunca va a git (está en tu gestor de contraseñas):
  • Clave SSH         → ~/.ssh/id_ed25519   (luego: gh auth login)
  • API keys          → ~/.secrets          (export CLAVE="...")
  • Códigos de recuperación de GitHub → solo en el gestor, no en el Mac
MSG
