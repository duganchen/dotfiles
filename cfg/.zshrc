# This is intended for Ubuntu VMs and their default purple terminals. I've
# found that under these conditions, it's actually very difficult to get a
# Zsh setup that's both worth using (with an appreciably richer user experience
# than BASH) and performant (not appreciably slower than BASH).

set -o emacs

HISTFILE=~/.zsh_history      # Location of history file
HISTSIZE=10000               # Number of lines kept in memory
SAVEHIST=10000               # Number of lines saved to file

autoload -Uz compinit && compinit

# This is where order matters. fzf-tab goes after compinit, but before
# zsh-autosuggestions
source ~/.zsh/fzf-tab/fzf-tab.plugin.zsh

source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

# This looks good with a Yaru terminal. The Pure prompt certainly does not.
source ~/.zsh/spaceship-prompt/spaceship.zsh

# From Ubuntu's BASH setup
export CLICOLOR=1
alias ls='ls --color=auto'

# My additions

if whence -p zoxide > /dev/null; then
  eval "$(zoxide init zsh)"
fi

if whence -p fzf > /dev/null; then
  source <(fzf --zsh)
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
if whence -p zsh-patina; then
  eval "$(zsh-patina activate)" 
fi

if [ -r /etc/zsh_command_not_found ]; then
  . /etc/zsh_command_not_found
fi


export EDITOR=nvim
export VISUAL=nvim
