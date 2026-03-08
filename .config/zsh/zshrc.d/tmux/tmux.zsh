#
#        Title:      tmux.zsh
#        Brief:      Configuração do tmux para o Termux
#        Path:       ~/.config/zsh/zshrc.d/tmux/tmux.zsh
#        Author:     John Kennedy a.k.a. jKyon
#        Created:    2026-03-06
#        Updated:    2026-03-07
#        Notes:      Auto-inicia tmux se instalado
#

# Verifica se tmux está instalado
if ! command -v tmux &> /dev/null; then
    echo "[AVISO] tmux não encontrado. Instale com: pkg install tmux"
    return
fi

# Só inicia tmux se:
# - Não estiver já dentro de uma sessão tmux
# - Estiver em terminal interativo
if [[ -z "$TMUX" ]] && [[ -t 0 ]]; then
    # Conta quantas sessões existem
    session_count=$(tmux list-sessions 2>/dev/null | wc -l)

    if [[ $session_count -gt 0 ]]; then
        # Pega o maior número de sessão existente e cria n+1
        last_session=$(tmux list-sessions -F '#{session_name}' 2>/dev/null | grep -E '^[0-9]+$' | sort -n | tail -1)
        new_session=$((${last_session:-0} + 1))
        tmux new-session -s "$new_session"
    else
        # Nenhuma sessão existe, cria a sessão 0
        tmux new-session -s 0
    fi
fi