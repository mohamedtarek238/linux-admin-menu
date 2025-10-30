#!/bin/bash
list_groups_action() {
  cut -d: -f1 /etc/group > /tmp/groups_list.txt
  zenity --text-info --title="System Groups" --filename=/tmp/groups_list.txt --width=400 --height=400
  rm -f /tmp/groups_list.txt
  return 0
}

register_action "List Groups" "Show all groups" "list_groups_action"

