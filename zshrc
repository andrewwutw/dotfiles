# Path to your oh-my-zsh installation.
export ZSH=$HOME/.oh-my-zsh

# zsh-completions
fpath=(/opt/local/share/zsh/site-functions $fpath)

plugins=()

if [ -f /opt/local/etc/profile.d/autojump.zsh ]; then
    . /opt/local/etc/profile.d/autojump.zsh
    plugins+=(autojump)
fi

# Set name of the theme to load.
# Look in ~/.oh-my-zsh/themes/
# Optionally, if you set this to "random", it'll load a random theme each
# time that oh-my-zsh is loaded.
ZSH_THEME="robbyrussell"

# Uncomment the following line to use case-sensitive completion.
# CASE_SENSITIVE="true"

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

# Which plugins would you like to load? (plugins can be found in ~/.oh-my-zsh/plugins/*)
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
# Example format: plugins=(rails git textmate ruby lighthouse)
# Add wisely, as too many plugins slow down shell startup.
plugins+=(git gnu-utils vagrant)

if [[ $OSTYPE == 'darwin'* ]]; then
  plugins+=(macos)
fi

if which fzf >/dev/null ;then
  plugins+=(fzf)
fi

# User configuration

export PATH="/opt/local/bin:/opt/local/sbin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin:/usr/local/go/bin:$HOME/bin:$HOME/.local/bin"
# export MANPATH="/usr/local/man:$MANPATH"

# Don't ask, only reminder for update.
zstyle ':omz:update' mode reminder

source $ZSH/oh-my-zsh.sh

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

# ssh
# export SSH_KEY_PATH="~/.ssh/dsa_id"

# override zsh prompt, add hostname.
PROMPT="%(?:%{$fg_bold[green]%}➜ :%{$fg_bold[red]%}➜ )"
# set special color for special host name.
if [[ "`hostname`" == "mac-mini-2019.local" ]]; then
  PROMPT+=' %{$fg[green]%}%{$bg[red]%}%m:'
elif [[ "`hostname`" == "intel-mac-mini-2023.local" ]]; then
  PROMPT+=' %{$fg[green]%}%{$bg[red]%}%m:'
elif [[ "`hostname`" == "m3-512g-4tb.local" ]]; then
  PROMPT+=' %{$fg[green]%}%m:'
elif [[ "`hostname`" == "m3-512g-8tb.local" ]]; then
  PROMPT+=' %{$fg[green]%}%m:'
elif [[ "`hostname`" == "m3-512g-8tb-2.local" ]]; then
  PROMPT+=' %{$fg[green]%}%m:'
elif [[ "`hostname`" == "M4-Max-MBP.local" ]]; then
  PROMPT+=' %{$fg[green]%}%m:'
else
  PROMPT+=' %{$fg[yellow]%}%m:'
fi
PROMPT+='%{$fg[cyan]%}%c%{$reset_color%} $(git_prompt_info)'

# Set personal aliases, overriding those provided by oh-my-zsh libs,
# plugins, and themes. Aliases can be placed here, though oh-my-zsh
# users are encouraged to define aliases within the ZSH_CUSTOM folder.
# For a full list of active aliases, run `alias`.
#

# load common variable settings
. ~/dotfiles/common-setting

# setup dircolrs
if which dircolors >/dev/null ;then
  eval $(dircolors -b $HOME/.dircolors)
fi

# Example aliases
# alias zshconfig="mate ~/.zshrc"
# alias ohmyzsh="mate ~/.oh-my-zsh"

# load common alias settings
. ~/dotfiles/common-alias

# load common function settings
. ~/dotfiles/common-func

# Setup keybindings for OSX home/end key.
# http://stackoverflow.com/questions/8638012/fix-key-settings-home-end-insert-delete-in-zshrc-when-running-zsh-in-terminat
bindkey  "^[[H"   beginning-of-line
bindkey  "^[[F"   end-of-line

# Setup zplug :
source ~/dotfiles/setup-zplug

# For Google Antigravity
local agy_path="$HOME/.antigravity/antigravity/bin"
if [[ -d "$agy_path" ]]; then
    alias agy="$agy_path/agy"
    alias antigravity="$agy_path/antigravity"
fi

# setup bat pager
if (( $+commands[bat] )); then

  bat() {
    setopt localoptions extendedglob
    local name="${@[-1]:-stdin}"
    name=${name//(#m)[\\?:.%]/\\$MATCH}   # Escape characters that are special in less prompt strings
    name=${name//\'/\'\\\'\'}             # Escape single quotes so they don't break the outer '...'
    command bat --pager="less -R -K -PM'${name} lines %lt-%lb/%L %pB\%'" "$@"
  }
  alias cat='bat --paging=never'
elif [[ "$OSTYPE" == darwin* ]]; then
  echo "沒有安裝 bat pager，可以用 MacPorts 安裝：sudo port install bat"
fi

# Load local settings.
[ -f "$HOME/.zshrc.local" ] && source "$HOME/.zshrc.local"

