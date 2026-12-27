
# shellcheck shell=bash
true  # dummy so that shellcheck directives from here on don't apply to whole file
# spell: ignore Mstrict PERLIO SHOWCOLORHINTS SHOWDIRTYSTATE SHOWSTASHSTATE SHOWUNTRACKEDFILES SHOWUPSTREAM STATESEPARATOR
# spell: ignore dupefind fromdos pycache tofrodos venv

# I used to set the following by editing ~/.bashrc, but with this here, I no longer need to do that.
# See /usr/lib/git-core/git-sh-prompt
# shellcheck disable=SC2034
GIT_PS1_SHOWDIRTYSTATE=1
# shellcheck disable=SC2034
GIT_PS1_SHOWUPSTREAM="auto"
# shellcheck disable=SC2034
GIT_PS1_SHOWSTASHSTATE=1
# shellcheck disable=SC2034
GIT_PS1_SHOWUNTRACKEDFILES=1
# shellcheck disable=SC2034
GIT_PS1_STATESEPARATOR=""
### Color:
# shellcheck disable=SC2034
GIT_PS1_SHOWCOLORHINTS=1
# shellcheck disable=SC2154
PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
#                     root: use 31 for red  here ^^
# shellcheck disable=SC2154
PROMPT_COMMAND='
    if declare -F __git_ps1 >/dev/null; then
        __git_ps1 "${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]" "\\\$ " "[%s]"
    fi
'
### No color:
#PROMPT_COMMAND='__git_ps1 "${debian_chroot:+($debian_chroot)}\u@\h:\w" "\\\$ " "[%s]"'
#PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '

# a simple replacement of this tool from the "tofrodos" package
function fromdos {
    PERLIO=':raw' perl -wMstrict -0777 -i -pe 's/\x0D\x0A?/\x0A/g and warn $ARGV."\n"' -- "$@"
    # the above operates on raw bytes; to use UTF-8 instead:
    #perl -wMstrict -CSD -0777 -i -pe 's/\x0D\x0A?/\x0A/g and warn $ARGV."\n"' -- "$@"
}

# find files with identical content
function dupefind {
	find . \( -type d \( -name '.venv*' -o -name node_modules -o -name __pycache__ -o -name '.*cache' -o -name .git \) -prune \) \
		-o \( ! -type d ! -empty -exec md5sum -b '{}' + \) | sort | uniq -w32 --all-repeated=separate
}

# be paranoid
#alias cp='cp -ip'
#alias mv='mv -i'
#alias rm='rm -i'

alias ..='cd ..'
alias ...='cd ../..'
alias cd..='cd ..'

alias l='ls -lAh'
alias la='ls -la'
alias ll='ls -lh'
alias lt='ls -lht'
alias lcr='ls -lAR --color | less -RXF'

alias :w='echo "this is not vi"'
alias :q='echo "this is not vi"'
alias :wq='echo "this is not vi"'

alias prl='perl -wM5.014 -MData::Dump'

alias full-upgrade='sudo apt update -y && sudo apt full-upgrade && sudo apt autoremove -y'

alias grep="grep --color=auto --exclude-dir=.git --exclude-dir=__pycache__ --exclude-dir=.ipynb_checkpoints --exclude-dir='.venv*' --exclude-dir='.*cache' --exclude-dir=node_modules --exclude='.*.swp'"

