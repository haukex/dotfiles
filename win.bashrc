
# shellcheck shell=bash
# spell: ignore ignoreboth
HISTCONTROL=ignoreboth

shopt -s histappend

if [ -f ~/.bash_aliases ]; then
    # shellcheck source=.bash_aliases
    . ~/.bash_aliases
fi

