#!/bin/bash
about_action() {
  zenity --info --title="About" --text="User & Group Management Tool\n\nCreated by Mohamed Tarek\nVersion 1.0\n\nA simple Bash + Zenity GUI for Linux administration."
}

register_action "About" "Information about this program" "about_action"

