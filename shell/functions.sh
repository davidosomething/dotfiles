# shellcheck shell=bash
# shell/functions.sh

export DKO_SOURCE="${DKO_SOURCE} -> shell/functions.sh"

# ============================================================================
# Directory
# ============================================================================

# Go to git root
cdr() {
  git rev-parse || return 1
  cd -- "$(git rev-parse --show-cdup)" || return 1
}

# ============================================================================
# edit upwards
# ============================================================================

eu() {
  end="/"
  gitroot=$(git rev-parse --show-cdup || echo '')
  [ -d "$gitroot" ] && end="$gitroot"
  x=$(pwd)
  while [ "$x" != "$end" ]; do
    result="$(find "$x" -maxdepth 1 -name "$1")"
    [ -f "$result" ] && {
      e "$result"
      return $?
    }
    x=$(dirname "$x")
  done
  return 1
}

# ============================================================================
# dev
# ============================================================================

# git or git status
g() {
  if [ $# -gt 0 ]; then
    git "$@"
  else
    git status --short --branch
  fi
}

xman() {
  xdg-open "man:${1}"
}

# Export repo files to specified dir
gitexport() {
  to_dir="${2:-./gitexport}"
  rsync -a "${1:-./}" "$to_dir" --exclude "$to_dir" --exclude .git
}

# Update composer packages without cache
cunt() {
  COMPOSER_CACHE_DIR=/dev/null composer update
}

# 1: port
killport() {
  # -t terse, just get pid
  # -i by internet addr
  # -sTCP:LISTEN  only the server listening, not clients connecting/browsers
  #               viewing
  local pid
  pid=$(lsof -t -iTCP:"$1" -sTCP:LISTEN)
  if [[ -z $pid ]]; then
    __dko_warn "Could not find a process on port $1"
  else
    kill -9 "$pid"
  fi
}

restart-compose-stacks() {
  docker ps --filter "label=com.docker.compose.project" --format '{{.Label "com.docker.compose.project.working_dir"}}' | sort -u | while read -r compose_dir; do
    if [ -d "$compose_dir" ]; then
      echo "Updating stack in: $compose_dir"
      cd "$compose_dir" && docker compose up -d
    else
      echo "Directory not found: $compose_dir"
    fi
  done
}

# ============================================================================
# Network tools
# ============================================================================

# Copy ssh key to clipboard
mykey() {
  enc="${1:-id_ecdsa_github}"
  pubkey="${HOME}/.ssh/${enc}.pub"
  [ ! -f "${pubkey}" ] && {
    (echo >&2 "Could not find public key ${pubkey}")
    return 1
  }

  command cat "$pubkey"

  # osc52 is a thing too...
  if __dko_has "pbcopy"; then
    pbcopy <"$pubkey"
    echo "Copied to clipboard using pbcopy"
  elif __dko_has "xsel"; then
    xsel --clipboard <"$pubkey"
    echo "Copied to clipboard using xsel"
  elif __dko_has "xclip"; then
    xclip "$pubkey"
    echo "Copied to clipboard using xclip"
  fi
}

publicip() {
  curl icanhazip.com 2>/dev/null \
    || dig +short @resolver2.opendns.com myip.opendns.com 2>/dev/null
}

# useful for finding things like INSECURE keys (Ed25519 and RSA < 3072 are no
# longer recommended for GitHub — prefer ECDSA P-384)
sshlistkeys() {
  for keyfile in ~/.ssh/id_*; do
    ssh-keygen -l -f "${keyfile}"
  done | uniq
}
