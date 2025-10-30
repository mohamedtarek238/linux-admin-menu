#!/bin/bash
modify_user_action() {
  if [ "$EUID" -ne 0 ]; then
    zenity --error --text="Modify User: please run as root."
    return 1
  fi

  USERNAME=$(zenity --entry --title="Modify User" --text="Enter username to modify:")
  [ -z "$USERNAME" ] && return 1

  NEW_HOME=$(zenity --entry --title="Modify User" --text="Enter new home directory (leave empty to skip):")
  NEW_SHELL=$(zenity --entry --title="Modify User" --text="Enter new shell (leave empty to skip):")

  CMD="usermod"
  [ -n "$NEW_HOME" ] && CMD+=" -d $NEW_HOME"
  [ -n "$NEW_SHELL" ] && CMD+=" -s $NEW_SHELL"
  CMD+=" $USERNAME"

  eval "$CMD" 2>/tmp/modify.err
  if [ $? -ne 0 ]; then
    zenity --error --text="Failed to modify user:\n$(< /tmp/modify.err)"
    rm -f /tmp/modify.err
    return 1
  fi
  zenity --info --text="User '$USERNAME' modified successfully."
  return 0
}

register_action "Modify User" "Modify an existing user" "modify_user_action"

