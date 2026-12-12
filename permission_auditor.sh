
#!/bin/bash

# ==========================================
# LINUX SECURITY TOOLKIT
# Module 5: Permission Auditor
# ==========================================

show_header() {
    clear
    echo
    echo "========================================"
    echo "       LINUX SECURITY TOOLKIT"
    echo "========================================"
    echo "          PERMISSION AUDITOR"
    echo "========================================"
}

show_section() {
    echo
    echo "----------------------------------------"
    echo " $1"
    echo "----------------------------------------"
}

# MODULE 1: HOME DIRECTORY PERMISSIONS

show_home_permissions() {
    show_section "HOME DIRECTORY PERMISSIONS"

    ls -ld "$HOME"

    if [ "$(stat -c '%a' "$HOME")" = "750" ]; then
        echo "Status: Expected restrictive permissions (750)."
    else
        echo "Status: Review home directory permissions."
    fi
}

# MODULE 2: WORLD-WRITABLE DIRECTORIES

show_world_writable() {
    show_section "WORLD-WRITABLE DIRECTORIES"

    echo "Checking /tmp for world-writable directories..."

    find /tmp -type d -perm -0002 -print 2>/dev/null

    echo
    echo "Note: /tmp is normally world-writable."
    echo "The sticky bit helps protect files inside it."
}

# MODULE 3: SUID AND SGID FILES

show_special_permissions() {
    show_section "SUID AND SGID FILES"

    echo "Files with SUID or SGID permissions:"

    find /usr/bin /usr/sbin \
        -type f -perm /6000 -print 2>/dev/null

    echo
    echo "Note: Some SUID/SGID files are legitimate system files."
    echo "Their presence alone does not indicate a vulnerability."
}

# MAIN EXECUTION

show_header

show_home_permissions
show_world_writable
show_special_permissions

echo
echo "========================================"
echo "       PERMISSION AUDIT COMPLETED"
echo "========================================"
