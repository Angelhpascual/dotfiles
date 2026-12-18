# dotfiles

Mi configuración del Mac: terminal, git, prompt, Karabiner y las apps que uso.
Sin magia: son mis archivos de configuración de verdad, y **GNU Stow** los enlaza en mi carpeta personal.

## Cómo funciona (en 30 segundos)

Cada carpeta de este repo es un "paquete" y copia la estructura de `~`:

```
~/.dotfiles/
├── zsh/         .zshrc .zshenv .zprofile .zimrc  y  .config/zsh/{aliases,exports,functions}.zsh
├── bash/        .bashrc .bash_profile .inputrc
├── git/         .gitconfig  y  .config/git/ignore
├── starship/    .config/starship.toml
├── gh/          .config/gh/config.yml        (sin hosts.yml: ese tiene el token)
├── karabiner/   .config/karabiner/
├── macos/       defaults.sh                  (ajustes de Dock, Finder, teclado…)
├── Brewfile                                  (todas las apps y herramientas)
└── install.sh                                (monta un Mac nuevo)
```

`stow zsh` crea `~/.zshrc → ~/.dotfiles/zsh/.zshrc`. Así que **editar `~/.zshrc` es editar el repo**.

## Día a día

| Quiero… | Hago… |
|---|---|
| Cambiar un alias | edito `~/.dotfiles/zsh/.config/zsh/aliases.zsh` y `reload` |
| Ver mis alias | `halias` |
| Guardar cambios | `cd ~/.dotfiles && git add -A && git commit -m "..." && git push` |
| Instalé una app nueva con brew | `brew bundle dump --force --file=~/.dotfiles/Brewfile` |
| Añadir un archivo nuevo, p. ej. `~/.config/foo/config` | `mkdir -p ~/.dotfiles/foo/.config/foo && mv ~/.config/foo/config ~/.dotfiles/foo/.config/foo/ && cd ~/.dotfiles && stow foo` (y añadir `foo` a `PACKAGES` en `install.sh`) |
| Quitar los enlaces de un paquete | `cd ~/.dotfiles && stow -D foo` |
| Actualizar todo lo de brew | `up` |

## Mac nuevo

```bash
git clone https://github.com/Angelhpascual/dotfiles.git ~/.dotfiles
~/.dotfiles/install.sh
```

Instala Homebrew, todas las apps del `Brewfile`, enlaza los paquetes y (si quieres) aplica los ajustes de macOS.
Los plugins de zsh (Zim) se descargan solos al abrir la terminal.

## 🔐 Lo que NO está aquí (y dónde está)

Este repo es **público**. Nunca entran claves. Van en el **gestor de contraseñas**:

- **Clave SSH** (`~/.ssh/id_ed25519` y `.pub`): es lo que me deja usar git/`gh` aunque no pueda entrar en la web.
- **Códigos de recuperación de GitHub** (`github-recovery-codes.txt`).
- **API keys**: en `~/.secrets` (fuera del repo), que `.zshrc` carga si existe:
  ```bash
  export ANTHROPIC_API_KEY="..."
  ```

## 🆘 Si pierdo el acceso a GitHub

Me pasó en diciembre de 2026: el SMS del 2FA no llegaba y tuve que pedir una recuperación de 1–3 días.
Para que no vuelva a pasar:

1. **Varias formas de 2FA**, no solo SMS: app (Google Authenticator) + **passkey** (Touch ID).
2. **Códigos de recuperación** guardados en el gestor de contraseñas. Con uno entro al instante.
3. **Clave SSH de respaldo** guardada en el gestor (y una segunda clave registrada desde otro dispositivo).
4. Si aun así me quedo fuera: en la pantalla del código → *More options* → *2FA recovery code* → *More options* → **Begin account or email recovery**. Pide un código por email y verificar dispositivo/SSH. **No cancelar** la solicitud ni mandar otra mientras se revisa.
5. Mientras tanto, la terminal sigue funcionando (`gh auth status`, `git push`). **No hacer `gh auth logout` ni borrar `~/.ssh`.**
