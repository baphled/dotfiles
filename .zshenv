export CUCUMBER_COLORS=comment=cyan
[[ -s "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

export XDG_CONFIG_HOME="$HOME/.config"

export GHOSTTY_RESOURCES_DIR="$HOME/.ghostty"

export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
if command -v pyenv >/dev/null 2>&1; then
  eval "$(pyenv init --path)"
  eval "$(pyenv init -)"
fi

export DICPATH="$HOME/.config/hunspell:${DICPATH:-}"
