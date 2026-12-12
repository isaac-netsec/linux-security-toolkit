
#!/bin/bash

# ==========================================
# LINUX SECURITY TOOLKIT
# Module 2: User and Group Audit
# ==========================================

show_header() {
    clear
    echo
    echo "========================================"
    echo "       LINUX SECURITY TOOLKIT"
    echo "========================================"
    echo "          USER AND GROUP AUDIT"
    echo "========================================"
}

show_section() {
    echo
    echo "----------------------------------------"
    echo " $1"
    echo "----------------------------------------"
}

show_current_user() {
    show_section "CURRENT USER"
    whoami
}

show_user_id() {
    show_section "USER ID INFORMATION"
    id
}

show_logged_users() {
    show_section "CURRENTLY LOGGED-IN USERS"
    if who | grep -q .; then
        who
    else
        echo "No login sessions reported."
    fi
}

show_system_users() {
    show_section "REGULAR USER ACCOUNTS"
    awk -F: '$3 >= 1000 && $3 < 60000 {print "Username: " $1 " | UID: " $3 " | Home: " $6 " | Shell: " $7}' /etc/passwd
}

show_groups() {
    show_section "AVAILABLE GROUPS"
    awk -F: '{print "Group: " $1 " | GID: " $3 " | Members: " ($4 == "" ? "None" : $4)}' /etc/group
}

# MAIN EXECUTION

show_header
show_current_user
show_user_id
show_logged_users
show_system_users
show_groups

echo
echo "========================================"
echo "       USER AUDIT COMPLETED"
echo "========================================"
