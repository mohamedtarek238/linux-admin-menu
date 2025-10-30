# 🧰 Linux Admin Menu (Zenity Bash Project)

A simple **Linux System Administration Menu** built using **Bash** and **Zenity**, providing a graphical interface for managing users, groups, and system info — all from an easy-to-use GUI.

---

## 🚀 Features

- ✅ GUI-based admin control using [Zenity](https://help.gnome.org/users/zenity/stable/)
- ✅ Add and remove system users
- ✅ Manage user groups
- ✅ View system information
- ✅ Modular design — each action is a standalone script
- ✅ Easily extendable: just drop a new `.sh` file into `actions/`

---

## 📂 Project Structure

linux-admin-menu/
├── main.sh # Main Zenity menu script
├── actions/ # Folder containing individual actions
│ ├── add_user.sh
│ ├── delete_user.sh
│ ├── list_users.sh
│ └── system_info.sh
└── README.md

---

## 🧑‍💻 Requirements

- Linux OS (tested on CentOS / Ubuntu)
- Bash shell
- Zenity package

### 🧩 Install Zenity

```bash
# For Ubuntu/Debian
sudo apt install zenity -y

# For RHEL/CentOS
sudo yum install zenity -y
git clone git@github.com:mohamedtarek238/linux-admin-menu.git
cd linux-admin-menu
chmod +x main.sh actions/*.sh
sudo ./main.sh
