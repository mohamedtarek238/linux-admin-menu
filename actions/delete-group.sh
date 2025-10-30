#!/bin/bash
delete_group_action() {
  if [ "$EUID" -ne 0 ]; then
    zenity --error --text="Delete Group: please run as root."
    return 1
  fi
  GROUP=$(zenity --entry --title="Delete Group" --text="Enter group name to delete:")
  [ -z "$GROUP" ] && return 1
  groupdel "$GROUP" 2>/tmp/groupdel.err
  if [ $? -ne 0 ]; then
    zenity --error --text="Failed to delete group:\n$(< /tmp/groupdel.err)"
    rm -f /tmp/groupdel.err
    return 1
  fi
  zenity --info --text="Group '$GROUP' deleted."
}

register_action "Delete Group" "Delete an existing group" "delete_group_action"

