#!/bin/sh
#
# WASI currently cannot disable canonical input or echo on the host TTY.
# This wrapper enables raw, no-echo input before moonrun so keypress-driven
# TUIs receive each key immediately, then restores the original TTY settings.

set -eu

if [ "$#" -lt 1 ]; then
  echo "usage: $0 <program.wasm> [args...]" >&2
  exit 2
fi

if [ ! -t 0 ]; then
  exec moonrun "$@"
fi

saved_tty=$(stty -g)
restore_tty() {
  stty "$saved_tty"
}
trap restore_tty EXIT HUP INT TERM

stty raw -echo
moonrun "$@"
