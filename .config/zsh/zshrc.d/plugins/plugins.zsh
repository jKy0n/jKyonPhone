# Configuração do zsh para o Termux
# Secção de plugins, expansão de funcionalidades e suas configurações
# Path: ~/.config/zsh/zshrc.d/plugins/plugins.zsh
# Autor jKyon (John Kennedy Loria Segundo)
# Data 2026-03-05 - Versão 1.0




# Plugins os plugins se encontrados em ~/.config/zsh/plugins/
for plugin in \
    "$HOME/.config/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh" \
    "$HOME/.config/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh" \
    "$HOME/.config/zsh/plugins/zsh-history-substring-search/zsh-history-substring-search.zsh"
do
    if [[ -r "$plugin" ]]; then
        # echo "[DEBUG] Carregando ${plugin:t}"
        source "$plugin"
    else
        echo "[ERRO] Não encontrou $plugin"
    fi
done


# Configurações para manter caminhos relativos no autocompletar
zstyle ':autocomplete:*' path-completion relative
zstyle ':autocomplete:*' file-suffixes ''
zstyle ':completion:*' path-completion no
zstyle ':completion:*:*:cd:*' ignore-parents parent pwd


autoload -Uz compinit
compinit
setopt COMPLETE_ALIASES