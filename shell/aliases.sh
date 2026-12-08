# shellcheck shell=bash
# shell/aliases.sh
# Not run by loader
# Sourced by both .zshrc and .bashrc, so keep it BASH compatible

export DKO_SOURCE="${DKO_SOURCE} -> shell/aliases.sh"

# ----------------------------------------------------------------------------
# safeguarding
# @see {@link https://github.com/sindresorhus/guides/blob/master/how-not-to-rm-yourself.md#safeguard-rm}
# ----------------------------------------------------------------------------

alias rm='rm -i'

# ----------------------------------------------------------------------------
# paths and dirs
# ----------------------------------------------------------------------------

alias ..='cd -- ..'
alias ....='cd -- ../..'
alias cd-='cd -- -'
alias cd..='cd -- ..'
alias cdd='cd -- "${DOTFILES}"'
alias cdl='cd -- "${LDOTDIR}"'
alias cdp='cd -- "${PROJECTS}"'
alias cdn='cd -- "${DOTFILES}/nvim"'
alias down='cd -- "${XDG_DOWNLOAD_DIR}"'
alias t="tree -a --noreport --dirsfirst -I '.git|node_modules|bower_components|.DS_Store'"

# ----------------------------------------------------------------------------
# ansible
# ----------------------------------------------------------------------------

alias ap='ansible-playbook -vvv'

# --------------------------------------------------------------------------
# Homebrew Aliases
# --------------------------------------------------------------------------

alias b='brew'
alias bi='b install'
alias bs='b search'
alias blfn='b ls --full-name'

alias bsvc='b services'
alias bsvr='b services restart'

alias bwhy='b uses --installed --recursive'

# ----------------------------------------------------------------------------
# cat (prefer bat)
# ----------------------------------------------------------------------------

alias crm='bat --plain README.md'
alias cpj='bat --plain package.json'
alias cps='jq .scripts package.json'
alias pyg='pygmentize -O style=rrt -f console256 -g'

# ----------------------------------------------------------------------------
# docker
# ----------------------------------------------------------------------------

alias dcd='docker compose down --remove-orphans'
alias dcr='docker compose restart'
alias dcud='docker compose up -d --remove-orphans'
alias dclogs='docker compose logs -f --timestamps'
alias dcpull='docker compose pull'

alias docker_rm_dead_volumes='docker volume rm $(docker volume ls -qf dangling=true)'

# ----------------------------------------------------------------------------
# editors
# ----------------------------------------------------------------------------

alias ega='e "${DOTFILES}/git/aliases.gitconfig"'
alias ehosts='se /etc/hosts'
alias epj='e package.json'
alias epw='e pnpm-workspace.yaml'
alias essh='e "${HOME}/.ssh/config"'
alias etmux='e "${DOTFILES}/tmux/tmux.conf"'
alias eze='e "${ZDOTDIR}/dot.zshenv"'
alias ezi='e "${ZDOTDIR}/zinit.zsh"'
alias ezl='e "${LDOTDIR}/zshrc"'
alias ezr='e "${ZDOTDIR}/.zshrc"'
# kill nvim instances listening on bin/e's global or tab-scoped socket
alias ke="pkill -f 'nvim(-tab-[0-9]+)?\.sock'"

# ----------------------------------------------------------------------------
# git
# ----------------------------------------------------------------------------

alias g-='git checkout -'
alias gb='git branch'
alias gbd='git branch -D'
alias gl='git l --max-count 20'
alias gm='git checkout "$(git symbolic-ref refs/remotes/origin/HEAD | cut -f4 -d/)"'

# ----------------------------------------------------------------------------
# gradle
# ----------------------------------------------------------------------------

alias gw='./gradlew -DUseMemcached=true'
alias gwc='gw compileJava'
alias gwr='gw run'

# ----------------------------------------------------------------------------
# java
# ----------------------------------------------------------------------------

alias pmddir='pmd pmd -dir ./ -format textcolor -rulesets '

# ----------------------------------------------------------------------------
# kubernetes
# ----------------------------------------------------------------------------

alias kctl='kubectl'
alias kctx='kubectx'
alias kns='kubens'

# --------------------------------------------------------------------------
# mise
# --------------------------------------------------------------------------

alias m='mise'

# ----------------------------------------------------------------------------
# node / JS
# ----------------------------------------------------------------------------

alias n='npm'
alias p='pnpm'
alias y='yarn'
alias yi='yarn install'
alias yr='yarn run'
alias yt='yarn test'

# ----------------------------------------------------------------------------
# python
# ----------------------------------------------------------------------------

alias py2='python2'
alias py3='python3'
alias py='python'

# https://snarky.ca/why-you-should-use-python-m-pip/
alias pip='python -m pip'
alias pir='pip install --requirement=requirements.txt'

alias getsubs='pipx run subliminal download -p opensubtitles -p shooter -p subscenter -p thesubdb -p tvsubtitles --language en '

# --------------------------------------------------------------------------
# rovodev
# --------------------------------------------------------------------------

alias rovodev='acli rovodev run --shadow'

# ----------------------------------------------------------------------------
# ruby
# ----------------------------------------------------------------------------

alias bun='bundle'
alias be='bun exec'

# ----------------------------------------------------------------------------
# ssh
# ----------------------------------------------------------------------------

# GitHub has no post-quantum auth keys and still suggests Ed25519, which is
# probably no longer a good idea — prefer ECDSA P-384 for GitHub keys.
# Keep this up to date with latest security best practices
# @see https://bauer.codes/post/2026/12/post-quantum-github-ssh/
# For ~/.ssh/config, also consider:
#   Host github.com
#       KexAlgorithms mlkem768x25519-sha256,sntrup761x25519-sha512
#       IdentityFile ~/.ssh/id_ecdsa_github
#       IdentitiesOnly yes
alias sshkeygen='ssh-keygen -t ecdsa -b 384 -a 100'

# ----------------------------------------------------------------------------
# sudo ops
# ----------------------------------------------------------------------------

alias root='sudo -s'
alias se='SUDO_EDITOR="$(which nvim)" sudo -e'

# ----------------------------------------------------------------------------
# rest of bins
# ----------------------------------------------------------------------------

alias brokensymlinks='find . -type l ! -exec test -e {} \; -print'
alias df='df -h'
alias ln='ln -v'
alias o='dko-open'
alias rsync='rsync --human-readable --partial --progress'
alias today='date +%Y-%m-%d'
alias tpr='tput reset' # really clear the scrollback
alias u='dot'
alias vag='vagrant'
alias vb='VBoxManage'
alias vbm='vb'
alias wget='wget --no-check-certificate --hsts-file="${XDG_DATA_HOME}/wget/.wget-hsts"'
alias xit='exit' # dammit

# ============================================================================

__alias_ls() {
  __almost_all='-A' # switched from --almost-all for old bash support
  __classify='-F'   # switched from --classify for old bash support
  __colorized='--color=auto'
  __groupdirs='--group-directories-first'
  __literal=''
  __long='-l'
  __single_column='-1'
  __timestyle=''

  if [ "$DOTFILES_OS" = 'Darwin' ]; then
    #__almost_all='-A'
    #__classify='-F'
    __colorized='-G'
    __groupdirs=''
  elif [ "$DOTFILES_OS" = 'Linux' ] &&
    [ "$DOTFILES_DISTRO" != 'busybox' ]; then
    __literal='-N'
    __timestyle='--time-style="+%Y%m%d"'
  fi

  # shellcheck disable=SC2139
  alias ls="ls $__colorized $__literal $__classify $__groupdirs $__timestyle"
  # shellcheck disable=SC2139
  alias la="ls $__almost_all"
  # shellcheck disable=SC2139
  alias l="ls $__single_column $__almost_all"
  # shellcheck disable=SC2139
  alias ll="l $__long"
  # shit
  alias kk='ll'

  unset __almost_all __classify __colorized __groupdirs \
    __literal __long __single_column __timestyle
}
__alias_ls
