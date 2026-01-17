# 1. P10K Instant Prompt (MUST stay at the top)
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# 2. Oh My Zsh Path & Plugins
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="powerlevel10k/powerlevel10k"

# Optimized plugin list: Removed 'pip' and 'npm' (redundant if using python/node)
plugins=(
    git zsh-autosuggestions zsh-syntax-highlighting 
    docker kubectl python yarn node zoxide fzf 
    colored-man-pages history-substring-search
)

source $ZSH/oh-my-zsh.sh

# 3. Path & Environment Variables
# Grouping exports improves readability and ensures PATH isn't mangled
export PATH="/opt/homebrew/opt/openjdk/bin:$PATH"
export JAVA_HOME="/Library/Java/JavaVirtualMachines/microsoft-25.jdk/Contents/Home"
export M2_HOME="/opt/homebrew/Cellar/maven/3.9.1"
export PATH="$M2_HOME/bin:$HOME/.rbenv/bin:$HOME/.local/bin:$PATH"
export PYENV_ROOT="$HOME/.pyenv"
export DASHSCOPE_API_KEY="sk-8931565389e249a7b894e7d13f1816be"
export DEEPSEEK_API_KEY="sk-679ef64ea70a407b98952aff16571160"

# 4. Tool Initializations (Using --no-rehash for speed where applicable)
eval "$(zoxide init zsh)"
eval "$(rbenv init - zsh)"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

# Load fzf and iterm2 integration only if files exist
[[ -f ~/.fzf.zsh ]] && source ~/.fzf.zsh
[[ -f ~/.iterm2_shell_integration.zsh ]] && source ~/.iterm2_shell_integration.zsh

# 5. Modern CLI Aliases (eza, bat, rg)
if command -v eza >/dev/null; then
  alias ls="eza --icons --group-directories-first"
  alias ll="eza -l --icons --git"
  alias la="eza -la --icons --git"
  alias tree='eza --tree'
fi

alias cat="bat"
alias rg='rg --smart-case --hidden'
alias jlab='nohup jupyter lab > $HOME/.jupyter/jupyter.log 2>&1 &'

# Navigation
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# 6. Advanced Zsh Completion Tuning
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' 'r:|[._-]=* r:|=*'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# 7. P10K Config (MUST stay at the bottom)
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh

# 8. Autojump
[ -f /opt/homebrew/etc/profile.d/autojump.sh ] && . /opt/homebrew/etc/profile.d/autojump.sh
export PATH="$HOME/.rbenv/bin:$PATH"
eval "$(rbenv init - zsh)"
