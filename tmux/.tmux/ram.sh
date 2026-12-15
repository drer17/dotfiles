#!/bin/sh
# RAM in use for the tmux status bar, from macOS's memory_pressure. This
# matches btop and Activity Monitor; tmux-cpu counts reclaimable memory as used.
# Red above 90%, like a failed prompt. Padding after the number stops the
# bar shifting as the value changes width.
memory_pressure | awk '/free percentage/ {
  used = 100 - $5
  printf "#[fg=%s]  %-4s", (used > 90 ? "#FF5C57" : "colour242"), used "%"
}'
