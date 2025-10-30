#!/bin/bash
add_group_action() {
  if [ "$EUID" -ne 0 ]; then
    zenity --error --text="Add Group: please run as root."
    return 1
  fi
  GROUP=$(zenity --entry --title="Add Group" --text="Enter group name:")
  [ -z "$GROUP" ] && return 1
  groupadd "$GROUP" 2>/tmp/groupadd.err
  if [ $? -ne 0 ]; then
    zenity --error --text="Failed to add group:\n$(< /tmp/groupadd.err)"
    rm -f /tmp/groupadd.err
    return 1
  fi
  zenity --info --text="Group '$GROUP' added successfully."
}

register_action "Add Group" "Add a new group to the system" "add_group_action"

