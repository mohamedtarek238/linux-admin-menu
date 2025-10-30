#!/bin/bash
enable_user_action() {
  if [ "$EUID" -ne 0 ]; then
    zenity --error --text="Enable User: please run as root."
    return 1
  fi
  USERNAME=$(zenity --entry --title="Enable User" --text="Enter username to unlock:")
  [ -z "$USERNAME" ] && return 1
  passwd -u "$USERNAME" 2>/tmp/unlock.err
  if [ $? -ne 0 ]; then
    zenity --error --text="Failed to enable user:\n$(< /tmp/unlock.err)"
    rm -f /tmp/unlock.err
    return 1
  fi
  zenity --info --text="User '$USERNAME' unlocked."
}

register_action "Enable User" "Unlock a user account" "enable_user_action"

