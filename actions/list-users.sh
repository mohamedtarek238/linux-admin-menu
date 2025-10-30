#!/bin/bash
# actions/02-list-users.sh

list_users_action() {
  cut -d: -f1 /etc/passwd > /tmp/users_list.txt
  zenity --text-info --title="System Users" --filename=/tmp/users_list.txt --width=400 --height=400
  rm -f /tmp/users_list.txt
  return 0
}

register_action "List Users" "Show system users" "list_users_action"

