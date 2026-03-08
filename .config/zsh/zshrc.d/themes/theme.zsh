# Configuração do zsh para o Termux
# Secção de theme - usando Powerlevel10k
# Path: ~/.config/zsh/zshrc.d/themes/theme.zsh
# Autor jKyon (John Kennedy Loria Segundo)
# Data 2026-03-05 - Versão 1.0




# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
	source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Carrega o tema Powerlevel10k
source ~/.config/zsh/plugins/powerlevel10k/powerlevel10k.zsh-theme

# Para customizar o Powerlevel10k, execute `p10k configure` ou edite o arquivo ~/.config/zsh/p10k.zsh.
# To customize prompt, run `p10k configure` or edit ~/.config/zsh/p10k.zsh.
[[ ! -f ~/.config/zsh/misc/p10k.zsh ]] || source ~/.config/zsh/misc/p10k.zsh