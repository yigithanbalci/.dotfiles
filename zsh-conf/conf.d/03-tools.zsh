# Tool initializations (cached — auto-invalidates when binaries update)

# FZF
_cached_eval fzf 'fzf --zsh'

# Zoxide
_cached_eval zoxide 'zoxide init zsh'

# Starship prompt
_cached_eval starship 'starship init zsh'

# NVM (lazy-loaded — saves ~534ms per shell)
export NVM_DIR="$HOME/.nvm"

__load_nvm() {
  unfunction nvm node npm npx yarn 2>/dev/null
  if [[ -s "$NVM_DIR/nvm.sh" ]]; then
    \. "$NVM_DIR/nvm.sh" --no-use
    [ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"
  elif [[ -s "/opt/homebrew/opt/nvm/nvm.sh" ]]; then
    \. "/opt/homebrew/opt/nvm/nvm.sh" --no-use
    [ -s "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm" ] && \. "/opt/homebrew/opt/nvm/etc/bash_completion.d/nvm"
  fi
  # --no-use skips activation; put the default Node on PATH now
  (( $+functions[nvm] )) && nvm use default --silent >/dev/null 2>&1
}

for __nvm_cmd in nvm node npm npx yarn; do
  eval "${__nvm_cmd}() { __load_nvm; ${__nvm_cmd} \"\$@\" }"
done
unset __nvm_cmd

# Opam (OCaml — lazy-loaded)
__load_opam() {
  unfunction opam ocaml ocamlfind dune 2>/dev/null
  [[ -r "$HOME/.opam/opam-init/init.zsh" ]] && source "$HOME/.opam/opam-init/init.zsh" > /dev/null 2> /dev/null
}
for __opam_cmd in opam ocaml ocamlfind dune; do
  eval "${__opam_cmd}() { __load_opam; ${__opam_cmd} \"\$@\" }"
done
unset __opam_cmd

# Dart CLI completion (lazy-loaded)
__load_dart_completion() {
  unfunction dart flutter 2>/dev/null
  [[ -f "$HOME/.dart-cli-completion/zsh-config.zsh" ]] && . "$HOME/.dart-cli-completion/zsh-config.zsh"
}
for __dart_cmd in dart flutter; do
  eval "${__dart_cmd}() { __load_dart_completion; ${__dart_cmd} \"\$@\" }"
done
unset __dart_cmd

# zmv - Advanced batch rename/move
# Usage examples:
# zmv '(*).log' '$1.txt'           # Rename .log to .txt
# zmv -w '*.log' '*.txt'           # Same thing, simpler syntax
# zmv -n '(*).log' '$1.txt'        # Dry run (preview changes)
# zmv -i '(*).log' '$1.txt'        # Interactive mode (confirm each)
autoload -Uz zmv

# Carapace
export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'
zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'
_cached_eval carapace 'carapace _carapace'
