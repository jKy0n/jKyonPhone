# Configuração do zsh para o Termux
# Secção de ssh-agent
# Path: ~/.config/zsh/zshrc.d/ssh-agent/ssh-agent.zsh
# Autor jKyon (John Kennedy Loria Segundo)
# Data 2026-03-05 - Versão 1.0




# Inicializa o ssh-agent
eval "$(ssh-agent -s)" > /dev/null

# Inicializa o keychain
eval $(keychain --eval --quiet jphone_github)
# echo "SSH Agent iniciado. Use 'ssh-add' para adicionar chaves."