
# shellcheck shell=bash
# spell: ignore ignoreboth
HISTCONTROL=ignoreboth

shopt -s histappend

# shellcheck source=.bash_aliases
test -f ~/.bash_aliases && . ~/.bash_aliases
# shellcheck source=/dev/null
test -f ~/.git-prompt.sh && . ~/.git-prompt.sh
# shellcheck source=/dev/null
test -f ~/.git-completion.bash && . ~/.git-completion.bash

