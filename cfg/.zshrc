# This is intended for Ubuntu VMs and their default purple terminals. I've
# found that under these conditions, it's actually very difficult to get a
# Zsh setup that's both worth using (with an appreciably richer user experience
# than BASH) and performant (not appreciably slower than BASH).

set -o emacs

HISTFILE=~/.zsh_history      # Location of history file
HISTSIZE=10000               # Number of lines kept in memory
SAVEHIST=10000               # Number of lines saved to file

# Paste in from Kali stuff

setopt autocd              # change directory just by typing its name
setopt interactivecomments # allow comments in interactive mode
setopt magicequalsubst     # enable filename expansion for arguments of the form ‘anything=expression’
setopt nonomatch           # hide error message if there is no match for the pattern
setopt notify              # report the status of background jobs immediately
setopt numericglobsort     # sort filenames numerically when it makes sense
setopt promptsubst         # enable command substitution in prompt

# configure key keybindings
bindkey -e                                        # emacs key bindings
bindkey ' ' magic-space                           # do history expansion on space
bindkey '^U' backward-kill-line                   # ctrl + U
bindkey '^[[3;5~' kill-word                       # ctrl + Supr
bindkey '^[[3~' delete-char                       # delete
bindkey '^[[1;5C' forward-word                    # ctrl + ->
bindkey '^[[1;5D' backward-word                   # ctrl + <-
bindkey '^[[5~' beginning-of-buffer-or-history    # page up
bindkey '^[[6~' end-of-buffer-or-history          # page down
bindkey '^[[H' beginning-of-line                  # home
bindkey '^[[F' end-of-line                        # end
bindkey '^[[Z' undo                               # shift + tab undo last action

setopt hist_expire_dups_first # delete duplicates first when HISTFILE size exceeds HISTSIZE
setopt hist_ignore_dups       # ignore duplicated commands history list
setopt hist_ignore_space      # ignore commands that start with space
setopt hist_verify            # show command with history expansion to user before running it

# force zsh to show the complete history
alias history="history 0"

# configure `time` format
TIMEFMT=$'\nreal\t%E\nuser\t%U\nsys\t%S\ncpu\t%P'

alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias diff='diff --color=auto'
alias ip='ip --color=auto'

export LESS_TERMCAP_mb=$'\E[1;31m'     # begin blink
export LESS_TERMCAP_md=$'\E[1;36m'     # begin bold
export LESS_TERMCAP_me=$'\E[0m'        # reset bold/blink
export LESS_TERMCAP_so=$'\E[01;33m'    # begin reverse video
export LESS_TERMCAP_se=$'\E[0m'        # reset reverse video
export LESS_TERMCAP_us=$'\E[1;32m'     # begin underline
export LESS_TERMCAP_ue=$'\E[0m'        # reset underline
export MANROFFOPT="-c"

# Kali stuff end

autoload -Uz compinit && compinit

# This is where order matters. fzf-tab goes after compinit, but before
# zsh-autosuggestions

# Kali
# Take advantage of $LS_COLORS for completion as well
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"
zstyle ':completion:*:*:kill:*:processes' list-colors '=(#b) #([0-9]#)*=0=01;31'

if [[ -f ~/.zsh/fzf-tab/fzf-tab.plugin.zsh ]]; then
  source ~/.zsh/fzf-tab/fzf-tab.plugin.zsh
fi

if [[ -f ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh ]]; then
  source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh
fi

if whence -p fzf > /dev/null; then
  source <(fzf --zsh)
fi

# This looks good with a Yaru terminal. The Pure prompt certainly does not.
source ~/.zsh/spaceship-prompt/spaceship.zsh

# From Ubuntu's BASH setup
export CLICOLOR=1
alias ls='ls --color=auto'

# My additions

if whence -p zoxide > /dev/null; then
  eval "$(zoxide init zsh)"
fi

if [ -f ~/.zsh/local.zsh ]; then
  source ~/.zsh/local.zsh
fi

if [ -f ~/.config/broot/launcher/bash/br ]; then
  source ~/.config/broot/launcher/bash/br
fi

if whence -p tmux > /dev/null; then
  # Stealing this from Omarchy
  alias t='tmux attach || tmux new -s Work'
fi

# This is clearly the best syntax highlighting plugin
# https://github.com/michel-kraemer/zsh-patina
# https://www.reddit.com/r/commandline/comments/1s618ty/zshpatina_a_blazingly_fast_zsh_syntax_highlighter/
if whence -p zsh-patina > /dev/null; then
  eval "$(zsh-patina activate)"
fi

if [ -r /etc/zsh_command_not_found ]; then
  export COMMAND_NOT_FOUND_INSTALL_PROMPT=1
  . /etc/zsh_command_not_found
fi

# I'm just going to use Omarchy's aliases until I decide I don't like them.
# I see that "lsa" is what most other setups have as "la"
if whence -p eza > /dev/null; then
  alias ls='eza -lh --group-directories-first --icons=auto'
  alias lsa='ls -a'
  alias lt='eza --tree --level=2 --long --icons --git'
  alias lta='lt -a'
fi

export EDITOR=nvim
export VISUAL=nvim
