alias ssh='kitty +kitten ssh'

# Kitty reads this at the first prompt. Don't let its preexec hook expose arguments.
[[ -z $KITTY_SHELL_INTEGRATION ]] || KITTY_SHELL_INTEGRATION+=' no-title'
_kitty_directory_title() {
  local dir=${(%):-%~}
  printf '\e]0;%s\a' "${dir//[[:cntrl:]]/}"
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _kitty_directory_title
