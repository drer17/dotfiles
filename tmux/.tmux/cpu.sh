#!/bin/sh
# CPU for the tmux status bar, from tmux-cpu. Padding after the number keeps
# the bar from shifting as the value goes between one and three digits.
scripts=~/.tmux/plugins/tmux-cpu/scripts
printf '%s\357\222\274  %-4s' "$("$scripts/cpu_fg_color.sh")" "$("$scripts/cpu_percentage.sh")"
