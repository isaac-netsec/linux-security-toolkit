
#!/bin/bash

# ==========================================
# LINUX SECURITY TOOLKIT
# Module 3: Network Audit
# ==========================================

show_header() {
    clear
    echo
    echo "========================================"
    echo "       LINUX SECURITY TOOLKIT"
    echo "========================================"
    echo "             NETWORK AUDIT"
    echo "========================================"
}

show_section() {
    echo
    echo "----------------------------------------"
    echo " $1"
    echo "----------------------------------------"
}

show_interfaces() {
    show_section "NETWORK INTERFACES"
    ip link
}

show_ip_addresses() {
    show_section "IP ADDRESSES"
    ip addr
}

show_listening_services() {
    show_section "LISTENING NETWORK SERVICES"
    ss -tuln
}

show_routing_table() {
    show_section "ROUTING TABLE"
    ip route
}

show_connectivity() {
    show_section "NETWORK CONNECTIVITY"
    if ping -c 4 -W 2 1.1.1.1; then
        echo "Connectivity test completed."
    else
        echo "Connectivity test failed."
    fi
}

# MAIN EXECUTION

show_header
show_interfaces
show_ip_addresses
show_listening_services
show_routing_table
show_connectivity

echo
echo "========================================"
echo "       NETWORK AUDIT COMPLETED"
echo "========================================"
