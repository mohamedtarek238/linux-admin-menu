#!/bin/bash
# actions/01-delete-user.sh

delete_user_action() {
  if [ "$EUID" -ne 0 ]; then
    zenity --error --text="Delete User: please run as root."
    return 1
  fi

  USERNAME=$(zenity --entry --title="Delete User" --text="Enter username to delete:")
  [ -z "$USERNAME" ] && { zenity --error --text="Username cannot be empty."; return 1; }

  zenity --question --title="Confirm" --text="Delete user '$USERNAME'?" --ok-label="Yes" --cancel-label="No"
  [ $? -ne 0 ] && return 0

  userdel -r "$USERNAME" 2>/tmp/userdel.err
  if [ $? -ne 0 ]; then
    ERR=$(< /tmp/userdel.err)
    zenity --error --text="Failed to delete user:\n$ERR"
    rm -f /tmp/userdel.err
    return 1
  fi

  zenity --info --text="User '$USERNAME' deleted."
  return 0
}

register_action "Delete User" "Delete an existing user" "delete_user_action"

