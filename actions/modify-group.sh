#!/bin/bash
modify_group_action() {
  if [ "$EUID" -ne 0 ]; then
    zenity --error --text="Modify Group: please run as root."
    return 1
  fi
  GROUP=$(zenity --entry --title="Modify Group" --text="Enter group to modify:")
  [ -z "$GROUP" ] && return 1
  NEW_NAME=$(zenity --entry --title="Modify Group" --text="Enter new group name:")
  [ -z "$NEW_NAME" ] && return 1
  groupmod -n "$NEW_NAME" "$GROUP" 2>/tmp/groupmod.err
  if [ $? -ne 0 ]; then
    zenity --error --text="Failed to modify group:\n$(< /tmp/groupmod.err)"
    rm -f /tmp/groupmod.err
    return 1
  fi
  zenity --info --text="Group '$GROUP' renamed to '$NEW_NAME'."
}

register_action "Modify Group" "Rename or modify a group" "modify_group_action"

