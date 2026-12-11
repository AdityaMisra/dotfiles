# Shell integrations for CLI tools. Each is skipped if the tool isn't installed.

# fzf: Ctrl-T (files), Alt-C (cd). Ctrl-R is taken over by atuin below.
if (( $+commands[fzf] )); then
  export FZF_DEFAULT_OPTS='--height=40% --layout=reverse --border --info=inline'
  if (( $+commands[fd] )); then
    export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
    export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
    export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
  fi
  export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:300 {} 2>/dev/null'"
  export FZF_ALT_C_OPTS="--preview 'eza --tree --level=2 --color=always --icons {}'"
  _cached_init fzf fzf --zsh
fi

# zoxide: `z foo` jumps to the most-used dir matching foo; `zi` = interactive.
_cached_init zoxide zoxide init zsh

# atuin: Ctrl-R full-screen fuzzy history (sync disabled in ~/.config/atuin/config.toml).
# Up-arrow stays as prefix search (options.zsh).
_cached_init atuin atuin init zsh --disable-up-arrow

# nvm: lazy-load so it doesn't cost ~300ms at every shell start.
# nvm.sh is in $NVM_DIR for the curl install, or in Homebrew's opt/ dir for `brew install nvm`
# (then $NVM_DIR only holds the installed Node versions).
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
_nvm_sh="$NVM_DIR/nvm.sh"
[[ -s $_nvm_sh ]] || _nvm_sh="$HOMEBREW_PREFIX/opt/nvm/nvm.sh"
if [[ -s $_nvm_sh ]]; then
  # Sourcing nvm.sh alone doesn't put a Node on PATH; `nvm use default` does.
  _nvm_lazy() { unfunction nvm node npm npx 2>/dev/null; source "$_nvm_sh"; nvm use default >/dev/null 2>&1; }
  for _c in nvm node npm npx; do eval "$_c() { _nvm_lazy; $_c \"\$@\" }"; done
  unset _c
fi

# bat: coloured man pages. `col -bx` strips the bold/underline codes man prints on macOS.
if (( $+commands[bat] )); then
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
  export MANROFFOPT="-c"
fi
