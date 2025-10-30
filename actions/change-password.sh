#!/bin/bash
change_password_action() {
  if [ "$EUID" -ne 0 ]; then
    zenity --error --text="Change Password: please run as root."
    return 1
  fi
  USERNAME=$(zenity --entry --title="Change Password" --text="Enter username:")
  [ -z "$USERNAME" ] && return 1
  PASSWORD=$(zenity --password --title="New Password" --text="Enter new password:")
  [ -z "$PASSWORD" ] && return 1
  echo "$USERNAME:$PASSWORD" | chpasswd 2>/tmp/passwd.err
  if [ $? -ne 0 ]; then
    zenity --error --text="Failed to change password:\n$(< /tmp/passwd.err)"
    rm -f /tmp/passwd.err
    return 1
  fi
  zenity --info --text="Password changed successfully for '$USERNAME'."
}

register_action "Change Password" "Change a user’s password" "change_password_action"

