#!/usr/bin/env sh
set -eu

for pkg in git curl nvim; do
  if ! command -v "$pkg" >/dev/null 2>&1; then
    echo "Dependency $pkg is not installed. Installal it before run setup."
    exit 1
  fi
done

mv ~/.config/nvim ~/.config/nvim.bak

mv ~/.local/share/nvim ~/.local/share/nvim.bak
mv ~/.local/state/nvim ~/.local/state/nvim.bak
mv ~/.cache/nvim ~/.cache/nvim.bak

git clone https://github.com/ViniUme/nvim-config ~/.config/nvim

rm -rf ~/.config/nvim/.git
