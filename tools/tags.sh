#!/bin/sh

script_dir="$(realpath $(dirname "${BASH_SOURCE[0]}"))"
git_root="$(cd $script_dir && git root)"

find "$git_root" | grep TAGS.md | while read i; do grep --with-filename "^#" "$i"; done \
  | sed "s:$git_root/::" | sed "s:/TAGS.md::"
