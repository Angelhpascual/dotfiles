# Funciones propias.

# cdd: elige una subcarpeta con fzf y entra en ella
function cdd() {
  cd "$(ls -d -- */ | fzf)" || echo "Carpeta no válida"
}
