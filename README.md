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
- `mkdir -vp ~/code`
- `git clone https://github.com/haukex/dotfiles.git ~/code/dotfiles`
- `~/code/dotfiles/bootstrap.sh` (note Python 3.11+ is required)
	- Note this installs the various <https://github.com/haukex/tools> CLI tools too
- `grep -qxF '~/code/dotfiles' ~/.git-mysync || echo '~/code/dotfiles' >>~/.git-mysync`
- `perl -Mlocal::lib | tee -a ~/.profile`


Notes on `.bashrc` and `.profile`
---------------------------------

- Optional: Disable `.bash_history` via `HISTFILE=` (I usually put this right after HISTSIZE and HISTFILESIZE)

- If color prompt isn't working, enable color in more terminals by changing the line `xterm-color) color_prompt=yes;;` to `xterm*|linux|screen*) color_prompt=yes;;`

- For `root`'s `PS1`, change `[01;32m\]` (green) to `[01;31m\]` (red)

- Example of adding directories to `PATH`: `test -d /path/to/bin && PATH="/path/to/bin${PATH:+:${PATH}}"`

### Umask

How to best change this has changed over the years.

Initially, it was a simple `umask 077` in the profile.

As of around 2021, it was required to find the lines that look like
`session optional pam_umask.so` in `/etc/pam.d/*` and append `umask=0077`,
though I believe the changes are system-wide.

Currently (2023), the "best" way I can tell to change the umask is
to run `chfn $USER` and set the "Other" field to `umask=077`.

See also `man login.defs`, `man pam_umask`, ...

Notes on Alpine
---------------

1. Change the colors to make the background transparent (may need to set color mode to "force-ansi-16color")

2. In the Config, set the option "User Domain" to a useful value if alpine complains on startup

3. In the Config, set the option "Pruning Rule" (near the bottom) to "don't rename, don't delete"


<!-- spell: ignore Mlocal cpanminus libio liblocal HISTFILE HISTFILESIZE HISTSIZE chfn pygments -->