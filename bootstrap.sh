#!/bin/bash
set -euxo pipefail
cd "$( dirname "${BASH_SOURCE[0]}" )"

# spell: ignore sysconfig rundll sysdm cpanm installdeps

function fallback {
	echo "ERROR: Something went wrong, falling back to basic (incomplete) file copying!"
	cp -avn .bash_aliases .vimrc .gitconfig .screenrc ~
	#exit 0
}
trap 'fallback' ERR

# Set up __git_ps1 and git bash completion
#TODO: Debian package `git` provides /etc/bash_completion.d/git-prompt (which loads /usr/lib/git-core/git-sh-prompt)
# and /usr/share/bash-completion/completions/git - and we could also check if the completions and __git_ps1 are defined.
# (Though fetching does have the advantage of always getting the newest version)
for WHAT in git-prompt.sh git-completion.bash; do
	test -e ~/".$WHAT" || curl -LsSfo ~/".$WHAT" "https://raw.githubusercontent.com/git/git/master/contrib/completion/$WHAT"
	#TODO: On Windows, this creates .bashrc, causing haukex-dotfiles-apply to not apply win.bashrc
	# Also, we should guard this with `test -f`, as win.bashrc now does
	grep -q "^source \~/\.$WHAT\$" ~/.bashrc || echo "source ~/.$WHAT" >>~/.bashrc
done

PYTHON3BIN="${PYTHON3BIN:-python}"  # user can override this
# make sure we've got a recent version before continuing:
"$PYTHON3BIN" -c 'import sys; print(sys.version); sys.exit(0 if sys.version_info>=(3,11) else 1)'

mkdir -vp ~/.config/git  # quick fix since haukex-dotfiles-apply doesn't do this yet

cpanm --installdeps "https://github.com/haukex/tools.git@main" \
	|| echo -e "\e[41m WARNING! \e[0m cpanm failed, didn't install Perl dependencies!"

set +x
py_scripts_dir=$("$PYTHON3BIN" -c 'import sysconfig; print(sysconfig.get_path("scripts", sysconfig.get_preferred_scheme("user")), end="")')
if command -v cygpath >/dev/null 2>&1; then py_scripts_dir=$(cygpath -u "$py_scripts_dir"); fi
if [[ -n "$py_scripts_dir" && ":${PATH-}:" != *":$py_scripts_dir:"* ]]; then
	echo -e "\e[43m WARNING! \e[0m $py_scripts_dir is not on PATH! \nPut this in ~/.profile if it's not there yet:"
	printf "export PATH=\"\${PATH:+\$PATH:}\"%q\n" "$py_scripts_dir"
	echo "Or, on Windows, run: rundll32.exe sysdm.cpl,EditEnvironmentVariables"
	export PATH="${PATH:+$PATH:}$py_scripts_dir"  # only applies to this script
fi
set -x

# My understanding is that this usage of --break-system-packages should be ok in combination
# with --user, since the latter means we're installing in ~/.local, and the dependencies we
# install here shouldn't significantly shadow the system ones.
"$PYTHON3BIN" -m pip install --upgrade --upgrade-strategy=eager --user --break-system-packages "haukex-tools@git+https://github.com/haukex/tools.git@main"

# Since this is intended to run in e.g. GitHub Codespaces,
# use --copy because hard links won't work across FS boundaries.
# Otherwise you're free to re-run haukex-dotfiles-apply without the option to create hard links.
"$PYTHON3BIN" -m haukex_tools.dotfiles_apply --copy .
