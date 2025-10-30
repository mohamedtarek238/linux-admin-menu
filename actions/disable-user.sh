#!/bin/bash
disable_user_action() {
  if [ "$EUID" -ne 0 ]; then
    zenity --error --text="Disable User: please run as root."
    return 1
  fi
  USERNAME=$(zenity --entry --title="Disable User" --text="Enter username to lock:")
  [ -z "$USERNAME" ] && return 1
  passwd -l "$USERNAME" 2>/tmp/lock.err
  if [ $? -ne 0 ]; then
    zenity --error --text="Failed to disable user:\n$(< /tmp/lock.err)"
    rm -f /tmp/lock.err
    return 1
  fi
  zenity --info --text="User '$USERNAME' has been locked."
}

register_action "Disable User" "Lock a user account" "disable_user_action"

