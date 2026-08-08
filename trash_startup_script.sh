#!/usr/bin/env bash

cat << 'EOF'
████████╗██████╗  █████╗ ███████╗██╗  ██╗
╚══██╔══╝██╔══██╗██╔══██╗██╔════╝██║  ██║
   ██║   ██████╔╝███████║███████╗███████║
   ██║   ██╔══██╗██╔══██║╚════██║██╔══██║
   ██║   ██║  ██║██║  ██║███████║██║  ██║
   ╚═╝   ╚═╝  ╚═╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝

  Safer delete for the terminal
=====================================================================

  This tool moves files and folders to ~/.trash instead of permanently
  deleting them. You can later list, restore, or empty the trash.

  Unlike the traditional 'rm' command (which leaves no way to recover
  deleted items), this script gives you a second chance.

  Optional: You can add the script to your PATH so you can run
  'trash' from anywhere. This is not required — you can do it later
  if you find it useful.

=====================================================================
EOF

sleep 1

setCommandGlobally() {
  local script_dir
  script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  local source_script="$script_dir/index.sh"
  local target="/usr/local/bin/trash"

  if [[ ! -f "$source_script" ]]; then
    echo "Error: cannot find $source_script"
    return 1
  fi

  chmod u+x "$source_script"

  if sudo ln -sf "$source_script" "$target"; then
    echo "Success: 'trash' is now available globally ($target)"
    return 0
  else
    echo "Error: failed to create symlink."
    return 1
  fi
}

read -rp "Would you like to access the trash command globally? [y/n] " res

if [[ "$res" == [Yy] ]]; then
  if setCommandGlobally; then
    cat << 'EOF'

  _____ _                 _                       _
 |_   _| |__   __ _ _ __ | | __  _   _  ___  _   _| |
   | | | '_ \ / _` | '_ \| |/ / | | | |/ _ \| | | | |
   | | | | | | (_| | | | |   <  | |_| | (_) | |_| |_|
   |_| |_| |_|\__,_|_| |_|_|\_\  \__, |\___/ \__,_(_)
                                 |___/

EOF
  fi
else
  echo "Skipped global install. You can still run it with: ./index.sh"
  exit 0
fi