
#!/bin/bash

# ==========================================
# LINUX SECURITY TOOLKIT
# Module 4: Log Analyzer
# ==========================================

show_header() {
    clear
    echo
    echo "========================================"
    echo "       LINUX SECURITY TOOLKIT"
    echo "========================================"
    echo "              LOG ANALYZER"
    echo "========================================"
}

show_section() {
    echo
    echo "----------------------------------------"
    echo " $1"
    echo "----------------------------------------"
}

# MODULE 1: SYSTEM LOGS

show_system_logs() {
    show_section "RECENT SYSTEM LOGS"

    if command -v journalctl >/dev/null 2>&1; then
        journalctl -n 20 --no-pager 2>/dev/null ||
            echo "System journal is unavailable."
    else
        echo "journalctl is not installed."
    fi
}

# MODULE 2: AUTHENTICATION LOGS

show_auth_logs() {
    show_section "AUTHENTICATION LOGS"

    if [ -f /var/log/auth.log ]; then
        sudo tail -n 20 /var/log/auth.log
    else
        echo "Authentication log file is unavailable."
    fi
}

# MODULE 3: FAILED LOGIN EVENTS

show_failed_logins() {
    show_section "FAILED AUTHENTICATION EVENTS"

    if [ -f /var/log/auth.log ]; then
        sudo grep -iE \
        "failed password|authentication failure|invalid user" \
        /var/log/auth.log | tail -n 20

    elif command -v journalctl >/dev/null 2>&1; then
        journalctl --no-pager 2>/dev/null |
        grep -iE "failed password|authentication failure|invalid user" |
        tail -n 20

    else
        echo "No supported authentication log source found."
    fi
}

# MAIN EXECUTION

show_header
show_system_logs
show_auth_logs
show_failed_logins

echo
echo "========================================"
echo "       LOG ANALYSIS COMPLETED"
echo "========================================"
