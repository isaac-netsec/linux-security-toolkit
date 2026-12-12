

#!/bin/bash

# ==========================================
# LINUX SECURITY TOOLKIT
# Module 6: Report Generator
# ==========================================

# Detect the directory containing this script
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# Store reports inside the project directory
REPORT_DIR="$SCRIPT_DIR/reports"

show_header() {
    clear
    echo
    echo "========================================"
    echo "       LINUX SECURITY TOOLKIT"
    echo "========================================"
    echo "           REPORT GENERATOR"
    echo "========================================"
}

show_section() {
    echo
    echo "----------------------------------------"
    echo " $1"
    echo "----------------------------------------"
}

generate_report() {

    # Create reports directory if necessary
    if ! mkdir -p "$REPORT_DIR"; then
        echo "Error: Could not create reports directory."
        return 1
    fi

    # Generate a unique report filename
    REPORT_FILE="$REPORT_DIR/security-report-$(date +%Y%m%d-%H%M%S).txt"

    # Collect system information
    {
        echo "========================================"
        echo "       LINUX SECURITY TOOLKIT"
        echo "========================================"
        echo "             SECURITY REPORT"
        echo "========================================"

        echo
        echo "DATE: $(date)"
        echo "HOSTNAME: $(hostname)"
        echo "CURRENT USER: $(whoami)"

        show_section "SYSTEM INFORMATION"

        uname -a
        uptime

        if command -v free >/dev/null 2>&1; then
            free -h
        fi

        show_section "USER AND GROUP INFORMATION"

        id
        who
        getent group

        show_section "NETWORK INFORMATION"

        if command -v ip >/dev/null 2>&1; then
            ip addr
            ip route
        else
            echo "IP utility is unavailable."
        fi

        if command -v ss >/dev/null 2>&1; then
            ss -tuln
        else
            echo "Socket utility is unavailable."
        fi

        show_section "HOME DIRECTORY PERMISSIONS"

        ls -ld "$HOME"

        show_section "WORLD-WRITABLE DIRECTORIES"

        find /tmp -type d -perm -0002 -print 2>/dev/null

        show_section "SUID AND SGID FILES"

        find /usr/bin /usr/sbin \
            -type f -perm /6000 -print 2>/dev/null

        show_section "RECENT SYSTEM LOGS"

        if command -v journalctl >/dev/null 2>&1; then
            journalctl -n 20 --no-pager 2>/dev/null
        else
            echo "System journal unavailable."
        fi

        echo
        echo "========================================"
        echo "          END OF REPORT"
        echo "========================================"

    } > "$REPORT_FILE"

    # Verify report creation
    if [ -s "$REPORT_FILE" ]; then
        echo
        echo "========================================"
        echo "       REPORT GENERATED"
        echo "========================================"
        echo
        echo "Report saved successfully."
        echo "Location: $REPORT_FILE"
    else
        echo "Error: Report generation failed."
        return 1
    fi
}

# MAIN EXECUTION

show_header
generate_report

echo
echo "========================================"
echo "       REPORT GENERATION COMPLETED"
echo "========================================"
