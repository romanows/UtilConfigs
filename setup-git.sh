#!/bin/bash
set -euo pipefail

git config --global user.name "Brian Romanowski"
git config --global user.email "romanows@gmail.com"

git config --global push.autoSetupRemote true
git config --global branch.autosetupmerge true
git config --global init.defaultBranch main

git config --global core.editor "nvim"
git config --global diff.tool "nvimdiff"
git config --global difftool.prompt false
git config --global difftool.nvimdiff.cmd 'nvim -d "$LOCAL" "$REMOTE"'
git config --global merge.tool "nvimdiff"
git config --global mergetool.prompt false
git config --global mergetool.keepBackup false
git config --global mergetool.nvimdiff.cmd 'nvim -d "$LOCAL" "$BASE" "$REMOTE" "$MERGED" -c "wincmd w"'
