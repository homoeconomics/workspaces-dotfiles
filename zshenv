# shellcheck shell=bash

# shellcheck disable=SC1091
[ -f "${HOME}/dotfriedrice/.config/zsh/.zshenv" ] && . "${HOME}/dotfriedrice/.config/zsh/.zshenv"

# Non-login shells (e.g. herdr) skip .zprofile, so load XDG and local env here.
if [ -n "${ZDOTDIR:-}" ]; then
  # shellcheck disable=SC1091
  [ -f "${ZDOTDIR}/.xdg.local" ] && . "${ZDOTDIR}/.xdg.local"
  # shellcheck disable=SC1091
  [ -f "${ZDOTDIR}/.zprofile.local" ] && . "${ZDOTDIR}/.zprofile.local"
fi
