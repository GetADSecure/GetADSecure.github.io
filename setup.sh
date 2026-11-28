#!/usr/bin/env bash
# One-time setup: turns this folder into a git repo, adds the PaperMod theme,
# and points it at the GetADSecure GitHub repo. Run once from inside the folder.
set -euo pipefail

command -v git  >/dev/null || { echo "Install git first:  brew install git";  exit 1; }
command -v hugo >/dev/null || { echo "Install Hugo first: brew install hugo"; exit 1; }

if [ -d .git ]; then
  echo "This folder is already a git repo; nothing to do."
  exit 0
fi

git init -b main
git submodule add --depth=1 https://github.com/adityatelange/hugo-PaperMod.git themes/PaperMod
git remote add origin https://github.com/GetADSecure/GetADSecure.github.io.git
git add .
git commit -m "Initial site"

echo
echo "Done. Preview with:  hugo server"
echo "Publish with:        git push -u origin main"
