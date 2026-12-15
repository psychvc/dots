# Navigation
function ..    ; cd .. ; end
function ...   ; cd ../.. ; end
function ....  ; cd ../../.. ; end
function ..... ; cd ../../../.. ; end

# Utilities
function grep     ; command grep --color=auto $argv ; end

# mv, rm, cp
abbr mv 'mv -v'
abbr rm 'rm -v'
abbr cp 'cp -v'

abbr nr 'npm run'
abbr npmrun 'npm run'
abbr pnpmrun 'pnpm run'

# because its easier to type.... 
# abbr yarn pnpm 

alias yarnn 'yarn'
alias yyarn 'yarn'
abbr typecheck 'pnpm typecheck'
abbr preflight 'pnpm preflight'

alias cx='chmod +x'
alias chw='sudo chown -R _brewadmin:admin'
alias where=which # sometimes i forget

# time to upgrade `ls`. use eza instead of dealing with coreutils, LS_COLORS blah blah
alias ls='eza --classify=auto --color --group-directories-first --sort=extension -A'
alias la='eza --classify=auto --color --group-directories-first --sort=extension -a -l --octal-permissions --no-permissions'

# use gdu (gdu-go) if available, as its faster on ssd
# Ehh.. yes gdu is much faster but doesnt support ** in ignore/excludes.  use them deliberately for now
# alias ncdu "command -v gdu-go > /dev/null && gdu-go  || ncdu"

abbr write-commit-message "git diffbranch | llm --system-fragment ~/code/dotfiles/private/prompts/devtools-commit-message.md --model=gemini-3-flash-preview"

abbr preflight 'pnpm run preflight'

# typos and abbreviations
abbr g git
abbr gi git
abbr gti git
abbr yearn yarn
abbr v vim
abbr bwre brew
abbr brwe brew

abbr cat 'bat -P'
abbr ccat 'cat'
# Skip line-numbers and grid. https://github.com/sharkdp/bat/blob/e608b331425ca2ce8f8d0bd37e7f90901f91eb99/src/style.rs#L27-L61
# In the future this can be `default,-numbers,-grid` but they haven't released in 18months so.....   
set -x BAT_STYLE "changes,header-filename,header-filesize,snip,rule"

abbr push "git push"
abbr dels "delta --side-by-side"

# `g co`, etc. subcommand expansion with `abbr`.
# todo, migrate to the new --command thing? https://github.com/paulirish/dotfiles/issues/121
function subcommand_abbr
  set -l cmd "$argv[1]"
  set -l short "$argv[2]"
  set -l long "$argv[3]"

  # Check that these strings are safe, since we're going to eval. 👺
  if not string match --regex --quiet '^[a-z]*$' "$short"
    or not string match --regex --quiet '^[a-z-/. ]*$' "$long"
    echo "Scary unsupported alias or expansion $short $long"; exit 1;
  end

  set -l abbr_temp_fn_name (string join "_" "abbr" "$cmd" "$short")
  # Subcommand arg expanesion via commandline -tokenize + abbr --position anywhere
  # thx lgarron for inspiration: https://github.com/lgarron/dotfiles/blob/2bc3e0282b/dotfiles/fish/.config/fish/abbr.fish & https://github.com/lgarron/dotfiles/blob/main/dotfiles/fish/.config/fish/dev.fish
  # https://www.reddit.com/r/fishshell/comments/16s0bsi/leveraging_abbr_for_git_aliases/
  set -l abbr_temp_fn "function $abbr_temp_fn_name
    set --local tokens (commandline --tokenize)
    if test \$tokens[1] = \"$cmd\"
      echo $long
    else
      echo $short
    end;
  end;
  abbr --add $short --position anywhere --function $abbr_temp_fn_name"
  eval "$abbr_temp_fn"
end

subcommand_abbr git c "commit -am"
abbr gitc "git commit -am"
subcommand_abbr git tc "commit -am"
subcommand_abbr git cm "commit --no-all -m"
subcommand_abbr git co "checkout"
subcommand_abbr git s "status"
subcommand_abbr git ts "status"
subcommand_abbr git amend "commit --amend --all --no-edit"
subcommand_abbr git hreset "reset --hard"
subcommand_abbr git cp "cherry-pick"
subcommand_abbr git cherrypick "cherry-pick"
subcommand_abbr git dif "diff"

# some of my git aliases
subcommand_abbr git db "diffbranch"
# fully expand because the alias is has a # which fucks with git-filter-branch.
subcommand_abbr git dbt "diff origin/main..."



# can only do one of these unless I adopt lucas's setup.
subcommand_abbr npm i "install"
#subcommand_abbr pnpm i "install"

abbr mtr "sudo mtr"

# is it a `main` or a `master` repo?
alias gitmainormaster="printf '%s\n' (git branch --format '%(refname:short)' --sort=-committerdate --list master main)  main | head -n 1"
alias main="git checkout (gitmainormaster)"
alias master="main"
alias mine="git checkout mine"



# Ripgrep > ag (silver_seacher).  By far. definitely faster and also doesnt buffer output so you can pipe it somewhere and it'll go as it happens
# -uu is the combo of `--no-ignore` and `--hidden` which is what i often want to look through gitignored stuff and other hidden things.
abbr rgu 'rg -uu'

# fd is fast but their multicore stuff is dumb and slow and bad. https://github.com/sharkdp/fd/issues/1203
# alias fd='command fd -j1 --exclude node_modules'
abbr fdfind 'fd'
# fd's -u  is equivalent to rg's -uu.
abbr fzfall 'fd --unrestricted | fzf'

# By default watchexec thinks the project origin is higher up.  So dumb.
abbr watchexec 'watchexec --project-origin . --ignore node_modules'



# for counting instances.. `ag -o 'metadata","name":".*?"' trace.json | sorteduniq`
alias sorteduniq="sort | uniq -c | sort --reverse --ignore-leading-blanks --numeric-sort" # -rbn
alias sorteduniq-asc="sort | uniq -c | sort --ignore-leading-blanks --numeric-sort"  # -bn


alias diskspace_report="df --si /"
alias hosts='sudo $EDITOR /etc/hosts'   # yes I occasionally 127.0.0.1 twitter.com ;)

alias resetmouse='printf '"'"'\e[?1000l'"'"

alias dotfiles="subl ~/code/dotfiles" # open dotfiles for viewing
alias gemset="subl ~/.gemini/settings.json" # edit gemini cli settings
abbr geminif 'gemini --model gemini-3-flash-preview'

# Networking. IP address, dig, DNS
alias dig="dig +nocmd any +multiline +noall +answer"
# wget sucks with certificates. Let's keep it simple.
alias wget="curl -L -O"

# Recursively delete `.DS_Store` files
alias cleanup_dsstore="find . -name '*.DS_Store' -type f -ls -delete"

alias ungz="gunzip -k"

alias how howzit
alias sr /usr/local/bin/sd
alias lld "ls -ld"
alias c clear
alias fl "f -a ForkLift"
alias got git
alias gut git
alias gp "git push"
alias gpl "git pull"
alias st "git status"
alias g cd
alias z cd
alias rmrf "rm -rf"
alias rmr "rm -r"
# Made these autoload functions but then they're hidden files...
# Mo' dots mo' problems

alias myfish 'cd ~/.dotfiles/home/.config/fish && vim ./config.fish'

function darkmode
  osascript -e 'tell application "System Events"
	tell appearance preferences
		set dark mode to true
	end tell
  end tell'
end

alias close='sudo /sbin/shutdown -h now'
alias reboot='sudo /sbin/reboot'
alias aliases="alias | sed 's/=.*//'"

alias dotfiles='cd $DOTFILES'

alias myconfig='cd $DOTFILES/home/.config'

alias myfish='cd $DOTFILES/home/.config/fish'

alias mylib='cd ~/Library/Application\ Support'


#alias emacs='emacsclient -c -a ""'

alias emacs='/Applications/Emacs.app/Contents/MacOS/bin/emacs'

alias brew_update="brew -v update; brew upgrade --force-bottle; brew cleanup; brew cask cleanup; brew doctor; npm-check -g -u"

alias update_brew_npm_gem='brew_update; npm install npm -g; npm update -g; sudo gem update --system; sudo gem update --no-document'

alias yt='open https://www.youtube.com'
