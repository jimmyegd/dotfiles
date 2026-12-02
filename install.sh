#!/bin/bash
set -e
cd ~/dotfiles

# === Detectar OS ===
if [ -n "$TERMUX_VERSION" ] || [ -d "$PREFIX" ] && [[ "$PREFIX" == *"com.termux"* ]]; then
  OS="termux"
elif [ -f /etc/os-release ]; then
  . /etc/os-release
  case "$ID" in
    arch|endeavouros|manjaro) OS="arch" ;;
    ubuntu|debian|pop|linuxmint) OS="debian" ;;
    *) OS="unknown" ;;
  esac
else
  OS="unknown"
fi
echo ">>> Detectado: $OS"

# === Instalar paquetes base ===
install_arch() {
  echo "=== Arch Linux ==="
  sudo pacman -Sy --noconfirm --needed \
    stow lsd zoxide \
    php php-pgsql php-redis composer \
    postgresql redis \
    jdk-openjdk go \
    zsh git curl wget

  # aichat no está en repos oficiales, va por AUR o cargo
  if ! command -v aichat >/dev/null 2>&1; then
    if command -v yay >/dev/null 2>&1; then yay -S --noconfirm aichat
    elif command -v paru >/dev/null 2>&1; then paru -S --noconfirm aichat
    else cargo install aichat --locked 2>/dev/null || echo "Instala yay/paru o cargo para aichat"
    fi
  fi
  sudo systemctl enable --now postgresql redis 2>/dev/null || true
}

install_debian() {
  echo "=== Debian/Ubuntu ==="
  sudo apt update
  sudo apt install -y \
    stow lsd zoxide \
    php php-pgsql php-redis composer \
    postgresql redis-server \
    default-jdk golang-go \
    zsh git curl wget

  if ! command -v aichat >/dev/null 2>&1; then
    cargo install aichat --locked 2>/dev/null || echo "Necesitas cargo para aichat: curl https://sh.rustup.rs -sSf | sh"
  fi
  sudo systemctl enable --now postgresql redis-server 2>/dev/null || true
}

install_termux() {
  echo "=== Termux ==="
  pkg update -y
  pkg install -y \
    stow lsd zoxide \
    php postgresql redis \
    openjdk-17 golang \
    zsh git curl wget

  # En Termux no hay systemctl, y aichat va por cargo
  if ! command -v aichat >/dev/null 2>&1; then
    pkg install -y rust
    cargo install aichat --locked
  fi
  # Termux: php-pgsql y php-redis vienen aparte
  pkg install -y php-pgsql php-redis 2>/dev/null || true
}

case "$OS" in
  arch) install_arch ;;
  debian) install_debian ;;
  termux) install_termux ;;
  *) echo "OS no soportado, instala manual: stow lsd zoxide php postgresql redis aichat java golang";;
esac

# === Oh My Zsh ===
echo "=== Instalando Zsh + Oh My Zsh ==="
if [ ! -d "$HOME/.oh-my-zsh" ]; then
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended --keep-zshrc
else
  omz update 2>/dev/null || true
fi

ZSH_CUSTOM=${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}

for plugin in \
  "jeffreytse/zsh-vi-mode:zsh-vi-mode" \
  "zsh-users/zsh-autosuggestions:zsh-autosuggestions" \
  "zdharma-continuum/fast-syntax-highlighting:fast-syntax-highlighting" \
  "marlonrichert/zsh-autocomplete:zsh-autocomplete" \
  "zsh-users/zsh-syntax-highlighting:zsh-syntax-highlighting"; do
  repo="${plugin%%:*}"; name="${plugin##*:}"
  if [ ! -d "$ZSH_CUSTOM/plugins/$name" ]; then
    git clone "https://github.com/$repo" "$ZSH_CUSTOM/plugins/$name"
  fi
done

# Fix para tu error viejo: si tu .zshrc busca ~/.zsh-syntax-highlighting, créalo como link
if [ ! -d "$HOME/.zsh-syntax-highlighting" ] && [ -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]; then
  ln -s "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" "$HOME/.zsh-syntax-highlighting"
fi

# === Stow ===
echo "Creando symlinks..."
# Solo hace stow de lo que existe
for pkg in zsh tmux nvim; do
  if [ -d "$pkg" ]; then
    stow -R "$pkg" && echo "OK $pkg" || echo "FALLO $pkg - revisa estructura"
  else
    echo "SKIP $pkg - no existe carpeta $pkg/"
  fi
done

# Cambiar shell a zsh (no en Termux, ahí se hace distinto)
if [ "$OS" != "termux" ]; then
  if [ "$SHELL" != "$(which zsh)" ]; then
    chsh -s "$(which zsh)" || true
  fi
fi

echo "✅ Listo en $OS"
