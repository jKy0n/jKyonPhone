# Configuração do zsh para o Termux
# Secção de histórico
# Path: ~/.config/zsh/zshrc.d/history/history.zsh
# Autor jKyon (John Kennedy Loria Segundo)
# Data 2026-03-05 - Versão 1.0




# Opções de histórico
HISTSIZE=10000
SAVEHIST=10000
HISTFILE=~/.config/zsh/zsh-secrets/zsh_history

# Definições do histórico
setopt append_history       # Anexa ao invés de sobrescrever
setopt share_history        # Histórico compartilhado entre sessões
setopt hist_ignore_all_dups # Ignora duplicatas
setopt hist_ignore_space    # Ignora comandos com espaço inicial
setopt inc_append_history   # Salva histórico imediatamente