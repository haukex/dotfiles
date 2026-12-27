Hauke's `.dotfiles`
===================

- `bootstrap.sh` installs Python prerequisites and then runs [`haukex-dotfiles-apply`](https://github.com/haukex/tools/blob/main/haukex_tools/dotfiles_apply.py), falling back to simple file copying of a few files in case something goes wrong
	- e.g. for use in GitHub Codespaces:
	  <https://docs.github.com/en/codespaces/setting-your-user-preferences/personalizing-github-codespaces-for-your-account#dotfiles>
- `push_simple.sh` is for `scp`ing a few basic files to a remote host (e.g. RPi)

Bootstrapping
-------------

On a fresh Ubuntu install, for example:
- `sudo apt install curl git python-is-python3 python3-pip python3-pygments cpanminus liblocal-lib-perl libio-socket-ssl-perl perl-doc`
- `mkdir ~/code`
- `git clone https://github.com/haukex/dotfiles.git ~/code/dotfiles`
- `~/code/dotfiles/bootstrap.sh` (note Python 3.11+ is required)
- `grep -qxF '~/code/dotfiles' ~/.git-mysync || echo '~/code/dotfiles' >>~/.git-mysync`
- `perl -Mlocal::lib | tee -a ~/.profile`


<!-- spell: ignore Mlocal cpanminus libio liblocal -->