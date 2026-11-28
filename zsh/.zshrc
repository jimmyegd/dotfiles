# autoload -Uz vcs_info
# precmd() { vcs_info }
# zstyle ':vcs_info:git:*' formats '%b '
# setopt PROMPT_SUBST
# NLINE=$'\n'
# PS1='%F{#cc6600}%*%f%F{green}☠☠%f%F{#cc6600}%D%f%F{green}☠☠%f%F{#009900}%~%f${NLINE}%B%F{#3bb300}jBlack%b%f\$ %F{red}${vcs_info_msg_0_}%f~>'


# PROMPT='%F{green}%*%f %F{blue}%~%f %F{red}${vcs_info_msg_0_}%f$ '

ZSH_THEME="agnoster"
# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:/usr/local/bin:$PATH
# Path to your oh-my-zsh installation.
export ZSH=$HOME/.oh-my-zsh
export EDITOR=nvim
# Set name of the theme to load --- if set to "random", it will
# load a random theme each time oh-my-zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes

# Set list of themes to pick from when loading at random
# Setting this variable when ZSH_THEME=random will cause zsh to load
# a theme from this variable instead of looking in $ZSH/themes/
# If set to an empty array, this variable will have no effect.
# ZSH_THEME_RANDOM_CANDIDATES=( "robbyrussell" "agnoster" )

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion.
# Case-sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment one of the following lines to change the auto-update behavior
# zstyle ':omz:update' mode disabled  # disable automatic updates
# zstyle ':omz:update' mode auto      # update automatically without asking
# zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Uncomment the following line to change how often to auto-update (in days).
# zstyle ':omz:update' frequency 13

# Uncomment the following line if pasting URLs and other text is messed up.
# DISABLE_MAGIC_FUNCTIONS="true"

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# You can also set it to another string to have that shown instead of the default red dots.
# e.g. COMPLETION_WAITING_DOTS="%F{yellow}waiting...%f"
# Caution: this setting can cause issues with multiline prompts in zsh < 5.7.1 (see #5765)
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# You can set one of the optional three formats:
# "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# or set a custom format using the strftime function format specifications,
# see 'man strftime' for details.
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder

# Which plugins would you like to load?
# Standard plugins can be found in $ZSH/plugins/
# Custom plugins may be added to $ZSH_CUSTOM/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git  zsh-vi-mode zsh-autosuggestions fast-syntax-highlighting zsh-autocomplete zsh-syntax-highlighting)
# plugins=(
#     git
#     zsh-vi-mode
#     zsh-autosuggestions
#     zsh-autocomplete
#     zsh-syntax-highlighting
# )


source $ZSH/oh-my-zsh.sh
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE="fg=black,bg=blue,bold,underline"
# export MANPATH="/usr/local/man:$MANPATH"

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
#   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"
# setopt LOCAL_OPTIONS NO_MONITOR
source $HOME/.zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Salto de linea para el prompt
NLINE=$'\n'
# Activar info de git
autoload -Uz vcs_info
precmd() { vcs_info }
zstyle ':vcs_info:git*' formats '(%b)'

# Prompt con ~> fijo
PROMPT='%F{#cc6600}%*%f%F{green}☠ %f%F{#cc6600}%D%f%F{green}☠ %f%F{#009900}%~%f${NLINE}%B%F{#3bb300}jBlack%b%f~> %F{red}${vcs_info_msg_0_}%f'

# Recortar ruta a 2 carpetas
PROMPT_DIRTRIM=2


eval "$(zoxide init zsh)"
alias ls=lsd

export XDG_RUNTIME_DIR=$HOME/.config/nvim/
alias ezsh='nvim ~/.zshrc'
alias szsh='source ~/.zshrc'
alias v='nvim'
# Usage: vgf "search_term"
vgf() {
  # Ensure a search term is provided
  if [[ -z "$1" ]]; then
    echo "Usage: vgf \"search_term\""
    return 1
  fi

  # Run ripgrep and pipe to fzf with a preview window
  local selected
  selected=$(rg --line-number --no-heading --color=always "$1" | \
    fzf --ansi \
        --preview 'bat --color=always --highlight-line {2} {1}' \
        --preview-window 'up,60%,border-bottom')

  # If a line was selected (fzf wasn't cancelled)
  if [[ -n "$selected" ]]; then
    # Parse the filename and line number
    local file=$(echo "$selected" | cut -d':' -f1)
    local line=$(echo "$selected" | cut -d':' -f2)

    # Open the file in Neovim at the correct line
    nvim "+$line" "$file"
  fi
}




vtmux() {
  if ! command -v tmux >/dev/null 2>&1; then
    echo "tmux no está instalado"
    return 1
  fi

  # Si no estás dentro de tmux, inicia una nueva sesión
  if [ -z "$TMUX" ]; then
    tmux new-session \; split-window -v
  else
    # Si ya estás dentro de tmux, solo divide
    tmux split-window -v
  fi
}



htmux() {
  if ! command -v tmux >/dev/null 2>&1; then
    echo "tmux no está instalado"
    return 1
  fi

  # Si no estás dentro de tmux, inicia una nueva sesión
  if [ -z "$TMUX" ]; then
    tmux new-session \; split-window -h
  else
    # Si ya estás dentro de tmux, solo divide
    tmux split-window -h
  fi
}


# Escucha en el puerto 9999 y manda todo lo que llegue al clipboard de Android
# Se queda en esta misma terminal, Ctrl+C para parar
clip-listen() {
  local PORT="${1:-9999}"

  echo "Escuchando en $PORT -> clipboard de Android"
  echo "Parar con: Ctrl+C"

  # Cuando le des Ctrl+C, que salga limpio y no deje el trap pegado
  trap 'echo ""; echo "Listener parado"; trap - INT; return 0' INT

  while true; do
    nc -l -p $PORT | termux-clipboard-set
    termux-toast 'Copiado a Android'
  done

  trap - INT
}


# Ver un panel con números, para decidir qué copiar
# Uso: cap
#      cap 2          -> panel 2 de la ventana actual
#      cap 0 2        -> ventana 0, panel 2
#      cap phpserverpos 2 -> ventana phpserverpos, panel 2
cap() {
  local TARGET="."

  if [ $# -eq 1 ]; then
    TARGET=".$1"
  elif [ $# -eq 2 ]; then
    TARGET="$1.$2"
  fi

  tmux capture-pane -t "$TARGET" -p -S - -E - -J | nl -ba | less
}

# Copiar un rango de líneas de un panel al buffer de tmux
# Uso: capb 2 50
#      capb 2 50 2          -> panel 2, líneas 2 a 50
#      capb 2 50 0 2        -> ventana 0, panel 2, líneas 2 a 50
#      capb 2 50 phpserverpos 2 -> ventana phpserverpos, panel 2
capb() {
  local INICIO="$1"
  local FIN="$2"
  local TARGET="."

  if [ $# -eq 3 ]; then
    TARGET=".$3"
  elif [ $# -eq 4 ]; then
    TARGET="$3.$4"
  fi

  if [ -z "$INICIO" ] || [ -z "$FIN" ]; then
    echo "Uso: capb <inicio> <fin> [ventana] [panel]"
    echo "Ej: capb 2 50 phpserverpos 2"
    return 1
  fi

  tmux capture-pane -t "$TARGET" -p -S - -E - -J | sed -n "${INICIO},${FIN}p" | tmux load-buffer -
  echo "Copiado al buffer de tmux: líneas $INICIO a $FIN del panel $TARGET"
  echo "Pegar con: Ctrl+b + ]"
}

# Carga secretos locales si existen
[ -f ~/.zshrc.startAscii ] && source ~/.zshrc.startAscii
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

