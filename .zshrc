# Path to your oh-my-zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load 
ZSH_THEME="candy" # candy, af-magic, agnoster

# Adapat update behavior
zstyle ':omz:update' mode disabled  # disable automatic updates
zstyle ':omz:update' mode reminder  # just remind me to update when it's time

# Command execution time stamp shown in the history command output
HIST_STAMPS="yyyy-mm-dd"

# Plugins to load
# Standard plugins: $ZSH/plugins/
# Custom plugins: $ZSH_CUSTOM/plugins/
plugins=(
    fzf-tab # to turn it on and off: toggle-fzf-tab
    git 
    fzf
    zsh-autosuggestions
    zsh-syntax-highlighting	
)

source $ZSH/oh-my-zsh.sh

# ALIASES
alias zshconfig="vim ~/.zshrc"
alias vimconfig="vim ~/.vimrc"
alias wezconfig="vim ~/.wezterm.lua"
alias tmuxconfig="vim ~/.tmux.conf"
alias c="clear"
alias h="history"
alias gh="history | grep"
alias eza="eza --icons=auto"

# enable zoxide
eval "$(zoxide init zsh)"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/usr/local/Caskroom/miniconda/base/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/usr/local/Caskroom/miniconda/base/etc/profile.d/conda.sh" ]; then
        . "/usr/local/Caskroom/miniconda/base/etc/profile.d/conda.sh"
    else
        export PATH="/usr/local/Caskroom/miniconda/base/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

