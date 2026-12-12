
#!/bin/bash

# ==========================================
# LINUX SECURITY TOOLKIT
# Module 7: Main Menu
# ==========================================

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

show_header() {
    clear
    echo
    echo "========================================"
    echo "       LINUX SECURITY TOOLKIT"
    echo "========================================"
    echo "          SECURITY AUDITING MENU"
    echo "========================================"
}

show_menu() {
    echo
    echo "----------------------------------------"
    echo "              MAIN MENU"
    echo "----------------------------------------"
    echo "1. System Information"
    echo "2. User and Group Audit"
    echo "3. Network Audit"
    echo "4. Log Analyzer"
    echo "5. Permission Auditor"
    echo "6. Generate Security Report"
    echo "0. Exit"
    echo
}

run_module() {
    local module="$1"

    if [ -f "$SCRIPT_DIR/$module" ]; then
        bash "$SCRIPT_DIR/$module"
    else
        echo "Error: Module $module was not found."
    fi
}

# MAIN MENU LOOP

while true
do
    show_header
    show_menu

    read -p "Select an option: " choice

    case "$choice" in

        1)
            run_module "security_toolkit.sh"
            ;;

        2)
            run_module "user_audit.sh"
            ;;

        3)
            run_module "network_audit.sh"
            ;;

        4)
            run_module "log_analyzer.sh"
            ;;

        5)
            run_module "permission_auditor.sh"
            ;;

        6)
            run_module "report_generator.sh"
            ;;

        0)
            echo
            echo "Exiting Linux Security Toolkit."
            exit 0
            ;;

        *)
            echo
            echo "Invalid option. Please try again."
            ;;

    esac

    echo
    read -p "Press Enter to return to the main menu..."
done
