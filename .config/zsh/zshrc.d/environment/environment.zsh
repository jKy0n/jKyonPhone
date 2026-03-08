# Configuração do zsh para o Termux
# Secção variáveis de ambiente
# Path: ~/.config/zsh/zshrc.d/environment/environment.zsh
# Autor jKyon (John Kennedy Loria Segundo)
# Data 2026-03-05 - Versão 1.0


# ══════════════════════════════════════════════════════════════
# Editor padrão
# ══════════════════════════════════════════════════════════════
export EDITOR=nvim
export VISUAL=nvim
export SUDO_EDITOR=nvim

# ══════════════════════════════════════════════════════════════
# Locale (evita erros de encoding)
# ══════════════════════════════════════════════════════════════
# export LANG=pt_BR.UTF-8
# export LC_ALL=pt_BR.UTF-8

# ══════════════════════════════════════════════════════════════
# Paths do Termux
# ══════════════════════════════════════════════════════════════
export PREFIX="/data/data/com.termux/files/usr"
export TERMUX_HOME="/data/data/com.termux/files/home"

# Scripts pessoais
export PATH="$HOME/.local/bin:$HOME/bin:$PATH"

# ══════════════════════════════════════════════════════════════
# Armazenamento Android (se termux-setup-storage foi executado)
# ══════════════════════════════════════════════════════════════
export ANDROID_STORAGE="$HOME/storage"
export DOWNLOADS="$HOME/storage/downloads"
export DCIM="$HOME/storage/dcim"

# ══════════════════════════════════════════════════════════════
# Cores e Terminal
# ══════════════════════════════════════════════════════════════
export TERM="xterm-256color"
export COLORTERM="truecolor"

# Cores para ls, grep, etc
export CLICOLOR=1
export LS_COLORS="di=34:ln=35:so=32:pi=33:ex=31:bd=34;46:cd=34;43"

# ══════════════════════════════════════════════════════════════
# Pager (less)
# ══════════════════════════════════════════════════════════════
export PAGER="less"
export LESS="-R --mouse --wheel-lines=3"
export LESSHISTFILE="$HOME/.cache/lesshst"

# ══════════════════════════════════════════════════════════════
# TMUX
# ══════════════════════════════════════════════════════════════
[[ -z "$TMUX" ]] && export SHELL=$(which zsh)

# ══════════════════════════════════════════════════════════════
# XDG Base Directories (organização)
# ══════════════════════════════════════════════════════════════
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_STATE_HOME="$HOME/.local/state"