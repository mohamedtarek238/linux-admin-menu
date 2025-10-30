#!/bin/bash
# main.sh - Zenity menu that sources action files and runs registered functions

ACTIONS_DIR="./actions"

# Require zenity
if ! command -v zenity &>/dev/null; then
  echo "Zenity not installed. Install: sudo apt install zenity"
  exit 1
fi

# arrays to hold registered actions
ACTION_NAMES=()
ACTION_DESCS=()
ACTION_FUNCS=()

# register function which action-files will call
register_action() {
  # usage: register_action "Name" "Description" "function_name"
  ACTION_NAMES+=("$1")
  ACTION_DESCS+=("$2")
  ACTION_FUNCS+=("$3")
}

# Source all action files (they should call register_action when sourced)
if [ ! -d "$ACTIONS_DIR" ]; then
  zenity --error --text="Actions folder not found: $ACTIONS_DIR"
  exit 1
fi

# Load actions in sorted order
for f in $(ls "$ACTIONS_DIR"/*.sh | sort); do
  [ -e "$f" ] || continue
  source "$f"
done

# if no actions registered
if [ ${#ACTION_NAMES[@]} -eq 0 ]; then
  zenity --error --text="No actions available."
  exit 1
fi

# build zenity list arguments: alternating columns (Action, Description)
ZENITY_ITEMS=()
for i in "${!ACTION_NAMES[@]}"; do
  ZENITY_ITEMS=("${ACTION_NAMES[$i]}" "${ACTION_DESCS[$i]}" "${ZENITY_ITEMS[@]}")
done

# show menu
CHOICE=$(zenity --list \
  --title="Main Menu" \
  --width=700 --height=450 \
  --column="Action" --column="Description" \
  "${ZENITY_ITEMS[@]}" \
  --ok-label="Run" --cancel-label="Exit")

# if cancel or closed
if [ -z "$CHOICE" ]; then
  exit 0
fi

# find index of choice
SELECTED_INDEX=-1
for i in "${!ACTION_NAMES[@]}"; do
  if [ "${ACTION_NAMES[$i]}" = "$CHOICE" ]; then
    SELECTED_INDEX=$i
    break
  fi
done

if [ $SELECTED_INDEX -lt 0 ]; then
  zenity --error --text="Selection not found."
  exit 1
fi

# call the registered function
FUNC_NAME="${ACTION_FUNCS[$SELECTED_INDEX]}"
if ! declare -f "$FUNC_NAME" >/dev/null 2>&1; then
  zenity --error --text="Function $FUNC_NAME not defined."
  exit 1
fi

# Execute the function (it may use zenity internally)
"$FUNC_NAME"
EXIT_CODE=$?

if [ $EXIT_CODE -eq 0 ]; then
  zenity --info --text="Action completed successfully."
else
  zenity --warning --text="Action exited with code $EXIT_CODE"
fi

exit $EXIT_CODE

