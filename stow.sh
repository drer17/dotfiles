#!/bin/bash
# Karabiner writes karabiner.json into ~/.config/karabiner, so create the dirs
# first and let stow link only the files, not the whole folder.
mkdir -p ~/.config/karabiner/assets/complex_modifications
stow aerospace nvim p10k tmux zsh wezterm karabiner
