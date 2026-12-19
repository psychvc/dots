set SUDO_ASKPASS (which askpass)
set ASKPASS_FORCE_CLI 1

#fish_add_path /run/current-system/sw/bin /nix/var/nix/profiles/default/bin /opt/local/sbin /opt/local/bin /usr/local/bin /usr/bin /bin /usr/local/sbin /usr/sbin /sbin 

eval (/opt/homebrew/bin/brew shellenv) 

set -gx DOTFILES $HOME/.dotfiles
set -gx DOROTHY $DOTFILES
set -gx PATH $DOTFILES/commands $PATH
set -gx fish_path $HOME/.config/omf

source $fish_path/init.fish

addPATH $DOTFILES/commands

set -x LESS -XMcifR
set -x TZ Europe/London

source ~/.config/fish/custom.fish

if status is-interactive && functions -q git_fzf_key_bindings
	git_fzf_key_bindings
end


# I don't need a prompt symbol for you-got-things-in-yr-stash
set --erase pure_symbol_git_stash

# Readline colors
set -g fish_color_autosuggestion 555 yellow
set -g fish_color_command 5f87d7
set -g fish_color_comment 808080
set -g fish_color_cwd 87af5f
set -g fish_color_cwd_root 5f0000
set -g fish_color_error 870000 --bold
set -g fish_color_escape af5f5f
set -g fish_color_history_current 87afd7
set -g fish_color_host 5f87af
set -g fish_color_match d7d7d7 --background=303030
set -g fish_color_normal normal
set -g fish_color_operator d7d7d7
set -g fish_color_param 5f87af
set -g fish_color_quote d7af5f
set -g fish_color_redirection normal
set -g fish_color_search_match --background=purple
set -g fish_color_status 5f0000
set -g fish_color_user 5f875f
set -g fish_color_valid_path --underline

set -g fish_color_dimmed 555
set -g fish_color_separator 999

# Git prompt status
set -g __fish_git_prompt_showdirtystate 'yes'
set -g __fish_git_prompt_showupstream auto
set -g pure_git_untracked_dirty false

# pure
set pure_threshold_command_duration 1
set pure_separate_prompt_on_error true
set pure_begin_prompt_with_current_directory false
set -U pure_color_success (set_color green)
set -U pure_color_git_dirty (set_color cyan)

set -U pure_color_git_unpushed_commits (set_color yellow)
set -U pure_color_git_unpulled_commits (set_color brgreen)

# prompt (lucid)

set -g lucid_prompt_symbol_error_color red

# Status Chars
#set __fish_git_prompt_char_dirtystate '*'
set __fish_git_prompt_char_upstream_equal ''
set __fish_git_prompt_char_upstream_ahead ''
set __fish_git_prompt_char_upstream_behind ''
set __fish_git_prompt_color_branch yellow
set __fish_git_prompt_color_dirtystate 'red'

set __fish_git_prompt_color_upstream_ahead ffb90f
set __fish_git_prompt_color_upstream_behind blue

set -g fish_pager_color_completion normal
set -g fish_pager_color_description 555 yellow
set -g fish_pager_color_prefix cyan
set -g fish_pager_color_progress cyan

# Raise file descriptor limit for development
ulimit -n 102400 2>/dev/null

# zoxide (fast directory jumper)
if type -q zoxide
    zoxide init fish | source
end


if test -d $HOME/.antigen/bundles/chriskempson/base16-shell
  . ~/.antigen/bundles/chriskempson/base16-shell/profile_helper.fish 
end

if type -q fzf
   source /opt/local/share/fzf/shell/key-bindings.fish
end


# Raise file descriptor limit for development
ulimit -n 102400 2>/dev/null
