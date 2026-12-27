#!/usr/bin/env zsh
# Smoke test of the module: are the aliases set up, and does completion work?
# It runs a real interactive zsh in a pseudo terminal.
# It does not depend on kubectl's full list of commands.
#
# usage: mise exec -- zsh -f test/smoke.zsh

emulate -R zsh
zmodload zsh/zpty

local module=${0:A:h:h}
local tmp=$(mktemp -d)
local output=

cleanup() {
  zpty -d shell 2>/dev/null
  command rm -rf $tmp
}
fail() {
  print -u2 -r -- "FAIL: $1"
  print -u2 -r -- "shell output: ${(V)output}"
  cleanup
  exit 1
}

# Reads the shell output until the condition holds, for at most 10 seconds.
wait_for() {
  local chunk
  repeat 100; do
    while zpty -r -t shell chunk; do output+=$chunk; done
    eval $1 && return 0
    sleep 0.1
  done
  return 1
}

(($+commands[kubectl])) || fail 'kubectl is not on PATH'

# The static zsh that mise installs does not find its own functions, such as compinit.
local -a zsh_functions=(${commands[zsh]:A:h:h}/share/zsh/*/functions(N/))

# Work on a copy, so the test starts without cached files and leaves the repository clean.
command cp -r $module/init.zsh $module/functions $tmp/
command rm -f $tmp/functions/_*(N)

# The order is the one zimfw uses: fpath, module, compinit.
print -r -- "fpath=($tmp/functions $zsh_functions \$fpath)
source $tmp/init.zsh
autoload -Uz compinit && compinit -u -d $tmp/.zcompdump
print -r -- \$aliases[kg] >$tmp/check
dump_buffer() { print -r -- \$BUFFER >$tmp/buffer }
zle -N dump_buffer
bindkey '^X^B' dump_buffer" >$tmp/.zshrc

# start outside of the repository, so no project configuration applies
cd $tmp
zpty -b shell "env HOME=$tmp ZDOTDIR=$tmp TERM=xterm zsh -d -i"

# the module did its part while the shell started
wait_for "[[ -s $tmp/check ]]" || fail 'the shell did not start'
[[ $(<$tmp/check) == 'kubectl get' ]] || fail 'the kubectl aliases are not set up'
print 'ok - kubectl aliases are set up'

# completion: a Tab press completes one well-known subcommand
zpty -w -n shell $'kubectl expl\t\C-x\C-b'
wait_for "[[ -s $tmp/buffer ]]" || fail 'the shell did not answer after Tab'
[[ $(<$tmp/buffer) == 'kubectl explain ' ]] || fail "Tab completed to '$(<$tmp/buffer)'"
print 'ok - kubectl completion works'

cleanup
