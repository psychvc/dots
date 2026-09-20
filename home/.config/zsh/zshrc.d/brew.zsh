# https://docs.brew.sh/Manpage#environment
export HOMEBREW_NO_ANALYTICS=1
export HOMEBREW_CASK_OPTS="${HOMEBREW_CASK_OPTS:---appdir=/Applications}"
alias bcu="brew cu"
alias brewup="brew update && brew upgrade"
alias caskup="brew cu -af"

system="$(uname -m)"
# /opt/homebrew
# eval $(/opt/homebrew/bin/brew shellenv)
if is-mac; then
	if test "$system" = 'x86_64'; then
        export HOMEBREW_PREFIX="/usr/local";
        export HOMEBREW_CELLAR="/usr/local/Cellar";
        export HOMEBREW_REPOSITORY="/usr/local/homebrew";
        fpath[1,0]="/usr/local/share/zsh/site-functions";
        export FPATH;
        eval "$(/usr/bin/env PATH_HELPER_ROOT="/usr/local" /usr/libexec/path_helper -s)"
        #export PATH="/usr/local/bin:/usr/local/sbin${PATH+:$PATH}";
        export MANPATH="/usr/local/share/man${MANPATH+:$MANPATH}:";
        export INFOPATH="/usr/local/share/info:${INFOPATH:-}";
	fi
fi


