
.PHONY: test
test:
	shellcheck ./*.sh .bash_aliases win_git_bash.profile win.bash_profile win.bashrc .devcontainer/initialize.sh
