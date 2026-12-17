# Environment
if test -x /opt/homebrew/bin/brew; and not set -q HOMEBREW_PREFIX
    /opt/homebrew/bin/brew shellenv fish | source
end
fish_add_path --path --move $HOME/.local/bin $HOME/.npm/bin $HOME/.cargo/bin $HOME/go/bin $HOME/bin $HOMEBREW_PREFIX/opt/rustup/bin

set -gx EDITOR nvim
set -gx VISUAL $EDITOR
set -gx PAGER 'less -RFXM'
set -gx BAT_PAGER 'less -RXF'

if status is-interactive
    set -g fish_greeting
    if isatty stdin
        set -gx GPG_TTY (tty)
    end

    # Git prompt
    set -g __fish_git_prompt_showdirtystate 1
    set -g __fish_git_prompt_showuntrackedfiles 1
    set -g __fish_git_prompt_showstashstate 1
    set -g __fish_git_prompt_showupstream informative
    set -g __fish_git_prompt_showcolorhints 1
    set -g __fish_git_prompt_use_informative_chars 1

    # Aliases and abbreviations
    alias v nvim
    alias vi /usr/bin/vim
    alias vim nvim
    alias vimdiff 'nvim -d'
    alias icat 'kitten icat'
    alias kc kubectl
    alias cdtmp 'cd $(mktemp -d)'
    alias docker-rm-dangling 'docker image prune'

    if command -sq eza
        alias ls 'eza --group-directories-first'
        alias la 'ls -a'
        alias lla 'ls -lha'
        alias lt 'ls --tree'
    else
        alias ls 'ls --color=auto'
        alias la 'ls -A'
    end
    alias ll 'ls -lh'

    if command -sq ip
        abbr -a ip ip -c=auto
    end
    if command -sq pacman
        abbr -a pacman-list-orphans pacman -Qtdq
        abbr -a pacman-pkg-info pacman -Q -i
        abbr -a pacx sudo pacman --remove
        abbr -a pacX sudo pacman --remove --nosave --recursive
    end

    if command -sq zoxide
        zoxide init fish | source
    end
    if command -sq atuin
        atuin init fish --disable-up-arrow | source
    end
end

if test -f ~/.fish_private
    source ~/.fish_private
end
