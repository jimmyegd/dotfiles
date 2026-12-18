#!/bin/bash
set -e
cd ~/dotfiles

# === Detectar OS ===
if [ -n "$TERMUX_VERSION" ] || [ -d "$PREFIX" ] && [[ "$PREFIX" == "com.termux" ]]; then
  OS="termux"
elif [ -f /etc/os-release ]; then
  . /etc/os-release
  case "$ID" in
  arch | endeavouros | manjaro) OS="arch" ;;
  ubuntu | debian | pop | linuxmint) OS="debian" ;;
  *) OS="unknown" ;;
  esac
else
  OS="unknown"
fi
echo ">>> Detectado: $OS"

install_arch() {
  echo "=== Arch Linux ==="
  sudo pacman -Sy --noconfirm --needed \
    stow lsd zoxide \
    php php-pgsql php-redis composer \
    postgresql redis \
    jdk-openjdk go \
    zsh git curl wget \
    android-tools lolcat

  # --- Hyprland + deps para screenshot ---
  sudo pacman -Sy --noconfirm --needed \
    hyprland kitty wofi waybar hyprpaper hyprsunset \
    grim slurp wl-clipboard swappy \
    brightnessctl playerctl wpctl

  # Para que adb funcione sin sudo
  sudo usermod -aG adbusers "$USER" 2>/dev/null || true
  echo ">>> Si acabas de agregarte a adbusers, cierra sesión y vuelve a entrar"

  # aichat no está en repos oficiales, va por AUR o cargo
  if ! command -v aichat >/dev/null 2>&1; then
    if command -v yay >/dev/null 2>&1; then
      yay -S --noconfirm aichat
    elif command -v paru >/dev/null 2>&1; then
      paru -S --noconfirm aichat
    else
      cargo install aichat --locked 2>/dev/null || echo "Instala yay/paru o cargo para aichat"
    fi
  fi
  sudo systemctl enable --now postgresql redis 2>/dev/null || true
  stow_hypr
}

install_debian() {
  echo "=== Debian/Ubuntu ==="
  sudo apt update
  sudo apt install -y \
    stow lsd zoxide \
    php php-pgsql php-redis composer \
    postgresql redis-server \
    default-jdk golang-go \
    zsh git curl wget \
    android-tools-adb lolcat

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
    zsh git curl wget \
    lolcat
  # NO va adb en Termux: adb es para la PC host, no para el teléfono

  # En Termux no hay systemctl, y aichat va por cargo
  if ! command -v aichat >/dev/null 2>&1; then
    pkg install -y rust
    cargo install aichat --locked
  fi
  # Termux: php-pgsql y php-redis vienen aparte
  pkg install -y php-pgsql php-redis 2>/dev/null || true
}

# === Stow Hyprland, solo Arch ===
stow_hypr() {
  echo "=== Stow Hyprland ==="

  # Solo tiene sentido en Arch con Hyprland
  if [ ! -d "$HOME/dotfiles/hypr" ]; then
    echo "No existe ~/dotfiles/hypr, me lo salto"
    return 0
  fi

  cd "$HOME/dotfiles" || return 1

  for file in hyprland.lua hyprsunset.conf; do
    if [ -f "$HOME/.config/hypr/$file" ] && [ ! -L "$HOME/.config/hypr/$file" ]; then
      echo ">>> Respaldo tu $file viejo"
      mv "$HOME/.config/hypr/$file" "$HOME/.config/hypr.bak/${file}.$(date +%Y-%m-%d_%H-%M-%S)"
    fi
  done

  # --restow para que si ya estaba, lo actualice sin error
  stow --restow hypr
  echo "✅ Hyprland linkeado: ~/.config/hypr/hyprland.lua -> ~/dotfiles/hypr/.config/hypr/hyprland.lua"
  # Habilitar servicio de usuario de hyprsunset para control de brillo
  systemctl --user enable --now hyprsunset.service 2>/dev/null || true
}

# === Fix Avante: compilar manualmente ===
fix_avante() {
  echo "=== Compilando Avante ==="

  # Dependencias para compilar
  if [ "$OS" = "arch" ]; then
    sudo pacman -Sy --noconfirm --needed base-devel cmake curl pkg-config
  elif [ "$OS" = "debian" ]; then
    sudo apt install -y build-essential cmake pkg-config libcurl4-openssl-dev
  elif [ "$OS" = "termux" ]; then
    pkg install -y clang cmake make pkg-config libcurl
  fi

  # Buscar donde quedó avante
  AVANTE_DIR=$(find "$HOME/.local/share/nvim" -type d -name "avante.nvim" 2>/dev/null | head -n 1)

  if [ -z "$AVANTE_DIR" ]; then
    echo "Avante no está instalado todavía, abre nvim una vez para que lazy lo descargue y luego corre este script de nuevo"
    return 0
  fi

  echo ">>> Compilando en: $AVANTE_DIR"
  cd "$AVANTE_DIR" || return 1
  make BUILD_FROM_SOURCE=true || make
  cd ~/dotfiles || true
  echo "✅ Avante compilado"
}

case "$OS" in
arch) install_arch ;;
debian) install_debian ;;
termux) install_termux ;;
*) echo "OS no soportado, instala manual: stow lsd zoxide php postgresql redis aichat java golang" ;;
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
  repo="${plugin%%:*}"
  name="${plugin##*:}"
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

fix_avante

echo "✅ Listo en $OS"
