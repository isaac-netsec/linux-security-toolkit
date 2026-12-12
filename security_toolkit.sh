
#!/bin/bash

# ==========================================
# LINUX SECURITY TOOLKIT
# Module 1: System Information
# ==========================================

show_header() {
    clear
    echo
    echo "========================================"
    echo "       LINUX SECURITY TOOLKIT"
    echo "========================================"
    echo "          SYSTEM INFORMATION"
    echo "========================================"
}

show_section() {
    echo
    echo "----------------------------------------"
    echo " $1"
    echo "----------------------------------------"
}

show_user() {
    show_section "CURRENT USER"
    whoami
}

show_hostname() {
    show_section "HOSTNAME"
    hostname
}

show_operating_system() {
    show_section "OPERATING SYSTEM"
    grep -E '^(PRETTY_NAME|VERSION_ID)=' /etc/os-release
}

show_system_uptime() {
    show_section "SYSTEM UPTIME"
    uptime
}

show_ip() {
    show_section "IP ADDRESSES"
    ip addr
}

show_route_table() {
    show_section "ROUTING TABLE"
    ip route
}

# MAIN EXECUTION

show_header
show_user
show_hostname
show_operating_system
show_system_uptime
show_ip
show_route_table

echo
echo "========================================"
echo "       MODULE 1 COMPLETED"
echo "========================================"

