#!/bin/bash
# actions/00-add-user.sh
# (sourced by main.sh)

add_user_action() {
  # optional: require root for actions that need it
  if [ "$EUID" -ne 0 ]; then
    zenity --error --text="Add User: please run main as root or use sudo for this action."
    return 1
  fi

  USERNAME=$(zenity --entry --title="Add User" --text="Enter username:")
  [ -z "$USERNAME" ] && { zenity --error --text="Username cannot be empty."; return 1; }

  PASSWORD=$(zenity --password --title="Set Password" --text="Enter password:")
  [ -z "$PASSWORD" ] && { zenity --error --text="Password cannot be empty."; return 1; }

  useradd -m "$USERNAME" 2>/tmp/adduser.err
  if [ $? -ne 0 ]; then
    ERR=$(< /tmp/adduser.err)
    zenity --error --text="Failed to add user:\n$ERR"
    rm -f /tmp/adduser.err
    return 1
  fi
  echo "$USERNAME:$PASSWORD" | chpasswd
  if [ $? -ne 0 ]; then
    zenity --error --text="Failed to set password."
    return 1
  fi
  unset PASSWORD
  zenity --info --text="User '$USERNAME' added successfully."
  return 0
}

# register this action with main
register_action "Add User" "Add a new user to the system" "add_user_action"

