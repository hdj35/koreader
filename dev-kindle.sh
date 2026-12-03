#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd -- "$(dirname -- "$0")" && pwd)"
brew_prefix="$(brew --prefix)"

export PATH="${brew_prefix}/opt/python@3.15/libexec/bin:${brew_prefix}/opt/findutils/libexec/gnubin:${brew_prefix}/opt/gnu-getopt/bin:${brew_prefix}/opt/make/libexec/gnubin:${brew_prefix}/opt/util-linux/bin:${brew_prefix}/opt/gettext/bin:${brew_prefix}/bin:${PATH}"
export EMULATE_READER_KINDLE=1

cd "$repo_root"
exec ./kodev run -s=kindle-paperwhite "$@"
