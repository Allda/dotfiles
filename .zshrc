# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

#if command -v tmux>/dev/null; then
#      [[ ! $TERM =~ screen ]] && [ -z $TMUX ] && exec tmux
#fi
# Base16 Shell
#BASE16_SHELL="$HOME/.config/base16-shell/scripts/base16-google-dark.sh"
#[[ -s $BASE16_SHELL ]] && source $BASE16_SHELL
# Path to your oh-my-zsh installation.
export ZSH=/home/araszka/.oh-my-zsh

# Set name of the theme to load.
# Look in ~/.oh-my-zsh/themes/
# Optionally, if you set this to "random", it'll load a random theme each
# time that oh-my-zsh is loaded.
# Uncomment the following line to use case-sensitive completion.
# ZSH_THEME="robbyrussell"
ZSH_THEME="powerlevel10k/powerlevel10k"
# CASE_SENSITIVE="true"

# Uncomment the following line to use hyphen-insensitive completion. Case
# sensitive completion must be off. _ and - will be interchangeable.
# HYPHEN_INSENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_ZSH_DAYS=13

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you want to change the command execution time
# stamp shown in the history command output.
# The optional three formats: "mm/dd/yyyy"|"dd.mm.yyyy"|"yyyy-mm-dd"
# HIST_STAMPS="mm/dd/yyyy"

# Would you like to use another custom folder than $ZSH/custom?
# ZSH_CUSTOM=/path/to/new-custom-folder
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
#plugins=(git common-aliases sudo docker autojump autopep8 dnf history pip pylint python zsh-autosuggestions dirhistory vscode jira pyenv)

# User configuration

export PATH="/usr/lib64/qt-3.3/bin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin:/home/araszka/bin:/home/araszka/.local/bin:/usr/local/go/bin:$GOPATH/bin:$HOME/.npm-global/bin"

export PYENV_ROOT="$HOME/.pyenv"
export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init --path)"
# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins=(git common-aliases sudo docker autojump autopep8 dnf history pip pylint python zsh-autosuggestions dirhistory vscode jira pyenv dirhistory zsh-uv-env)

if [ -n "$PYTHONPATH" ]; then
    export PYTHONPATH='/home/araszka/.local/lib/python3.11/site-packages/pdm/pep582':$PYTHONPATH
else
    export PYTHONPATH='/home/araszka/.local/lib/python3.11/site-packages/pdm/pep582'
fi

# export MANPATH="/usr/local/man:$MANPATH"
source $ZSH/oh-my-zsh.sh

# You may need to manually set your language environment
# export LANG=en_US.UTF-8

# Preferred editor for local and remote sessions
# if [[ -n $SSH_CONNECTION ]]; then
   export EDITOR='vim'
# else
#   export EDITOR='mvim'
# fi

# Compilation flags
# export ARCHFLAGS="-arch x86_64"

# ssh
# export SSH_KEY_PATH="~/.ssh/dsa_id"
#source ~/.oh-my-zsh/plugins/zsh-autocomplete/zsh-autocomplete.plugin.zsh

autoload -U compinit && compinit

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#
# Example aliases
 alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

#GIT aliases
alias gi='git init'
alias gs='git status '
alias ga='git add '
alias gb='git branch '
alias gd='git diff'
#alias go='git checkout '
alias gk='gitk --all&'
alias gx='gitx --all'
alias grw='git review'

alias got='git '
alias get='git '

alias trcz='trans :cs '
alias tren='trans cs: '

#alias c='xclip'
#alias v='xclip -o'

alias c='code .'


function extract()      # Handy Extract Program
{
    if [ -f $1 ] ; then
        case $1 in
            *.tar.bz2)   tar xvjf $1     ;;
            *.tar.gz)    tar xvzf $1     ;;
            *.bz2)       bunzip2 $1      ;;
            *.rar)       unrar x $1      ;;
            *.gz)        gunzip $1       ;;
            *.tar)       tar xvf $1      ;;
            *.tbz2)      tar xvjf $1     ;;
            *.tgz)       tar xvzf $1     ;;
            *.zip)       unzip $1        ;;
            *.Z)         uncompress $1   ;;
            *.7z)        7z x $1         ;;
            *)           echo "'$1' cannot be extracted via >extract<" ;;
        esac
    else
        echo "'$1' is not a valid file!"
    fi
}

function podman-bash(){
    podman run -it --entrypoint="" $1 /bin/bash
}
#
# path for RHPKG and RPKG
export REQUESTS_CA_BUNDLE="/etc/pki/tls/certs/ca-bundle.crt"

#eval $(thefuck --alias)
#alias f='fuck'

alias prettyjson='python -m json.tool'

#ignore ORIG_HEAD when using TAB to complete command
zstyle ':completion:*:*' ignored-patterns '*ORIG_HEAD'

alias brno="curl wttr.in/brno"
alias weather='function _weather(){ curl "wttr.in/$1"; };_weather'
alias nosetests-html='nosetests --with-coverage  --cover-html --cover-html-dir=cover'
alias grw-mx='grw --reviewers sochotni mbirger'
alias mx-conf='$EDITOR /etc/metaxor/metaxor.conf'
alias w='cd ~/workspace'
alias jqless='jq -C | less'
alias k='kubectl'
export GOPATH=$HOME/go
export PATH=$PATH:$GOPATH/bin
#export PATH="$PYENV_ROOT/bin:$PATH"
#eval "$(pyenv init -)"

export JIRA_URL="https://issues.redhat.com"
export PYENV_ROOT="$HOME/.pyenv"
command -v pyenv >/dev/null || export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init -)"

# To customize prompt, run `p10k configure` or edit ~/.p10k.zsh.
[[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh && prompt_nordvpn() { }
# Enable Powerlevel10k instant prompt. Should stay close to the top of ~/.zshrc.
# Initialization code that may require console input (password prompts, [y/n]
# confirmations, etc.) must go above this block; everything else may go below.
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

autoload -U +X bashcompinit && bashcompinit
complete -o nospace -C /usr/bin/terraform terraform

fpath+=~/.zfunc; autoload -Uz compinit; compinit


# Claude settings
export CLAUDE_CODE_USE_VERTEX=1
export CLOUD_ML_REGION=us-east5
export ANTHROPIC_VERTEX_PROJECT_ID='itpc-gcp-pnd-pe-eng-claude'
export ANTHROPIC_MODEL='claude-sonnet-4-6'
export ANTHROPIC_SMALL_FAST_MODEL='claude-sonnet-4@20250514'
