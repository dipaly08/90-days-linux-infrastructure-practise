#!/bin/bash
 
# =====================================================
# DAY 13 - COMPLETE BASH AUTOMATION TOOLKIT
# Enterprise Linux Administration Practice
# =====================================================
 
set -o pipefail
 
LOG_FILE="$HOME/linux_admin_toolkit.log"
 
# -------------------------------
# 1. LOGGING FUNCTION
# -------------------------------
 
log_message() {
    local LEVEL="$1"
    local MESSAGE="$2"
 
    echo "$(date '+%F %T') [$LEVEL] $MESSAGE" | tee -a "$LOG_FILE"
}
 
# -------------------------------
# 2. INPUT VALIDATION
# -------------------------------
 
if [[ $# -lt 1 || $# -gt 2 ]]; then
    echo "Usage: $0 <server_name> [username]"
    exit 1
fi
 
SERVER="$1"
USERNAME="${2:-$USER}"
 
if [[ ! "$SERVER" =~ ^[a-zA-Z0-9._-]+$ ]]; then
    echo "ERROR: Invalid server name."
    exit 2
fi
 
if [[ ! "$USERNAME" =~ ^[a-zA-Z0-9._-]+$ ]]; then
    echo "ERROR: Invalid username."
    exit 2
fi
 
log_message "INFO" "Automation started for $SERVER"
 
# -------------------------------
# 3. VARIABLES AND COMMAND SUBSTITUTION
# -------------------------------
 
HOSTNAME_VALUE=$(hostname)
CURRENT_DATE=$(date)
CURRENT_USER=$(whoami)
 
echo
echo "========== SYSTEM INFORMATION =========="
echo "Server Label : $SERVER"
echo "Hostname     : $HOSTNAME_VALUE"
echo "Current User : $CURRENT_USER"
echo "Date         : $CURRENT_DATE"
 
# -------------------------------
# 4. ARITHMETIC
# -------------------------------
 
NUMBER1=100
NUMBER2=50
 
SUM=$((NUMBER1 + NUMBER2))
DIFFERENCE=$((NUMBER1 - NUMBER2))
MULTIPLICATION=$((NUMBER1 * NUMBER2))
 
echo
echo "========== ARITHMETIC =========="
echo "Sum: $SUM"
echo "Difference: $DIFFERENCE"
echo "Multiplication: $MULTIPLICATION"
 
# -------------------------------
# 5. IF / ELSE / ELIF
# -------------------------------
 
echo
echo "========== USER CHECK =========="
 
if id "$USERNAME" >/dev/null 2>&1; then
    echo "User $USERNAME exists."
    log_message "SUCCESS" "User $USERNAME exists."
elif [[ -z "$USERNAME" ]]; then
    echo "Username is empty."
else
    echo "User $USERNAME does not exist."
    log_message "WARNING" "User $USERNAME not found."
fi
 
# -------------------------------
# 6. CASE STATEMENT
# -------------------------------
 
echo
echo "========== CASE STATEMENT =========="
 
case "$HOSTNAME_VALUE" in
    localhost)
        echo "Localhost system detected."
        ;;
    *)
        echo "System hostname: $HOSTNAME_VALUE"
        ;;
esac
 
# -------------------------------
# 7. FOR LOOP
# -------------------------------
 
echo
echo "========== FOR LOOP =========="
 
SERVERS=("server1" "server2" "server3" "server4")
 
for SERVER_NAME in "${SERVERS[@]}"
do
    echo "Checking server label: $SERVER_NAME"
done
 
# -------------------------------
# 8. WHILE LOOP
# -------------------------------
 
echo
echo "========== WHILE LOOP =========="
 
COUNT=1
 
while [[ "$COUNT" -le 5 ]]
do
    echo "Count: $COUNT"
    ((COUNT++))
done
 
# -------------------------------
# 9. UNTIL LOOP
# -------------------------------
 
echo
echo "========== UNTIL LOOP =========="
 
COUNT=1
 
until [[ "$COUNT" -gt 5 ]]
do
    echo "Until count: $COUNT"
    ((COUNT++))
done
 
# -------------------------------
# 10. BREAK AND CONTINUE
# -------------------------------
 
echo
echo "========== BREAK AND CONTINUE =========="
 
for NUMBER in {1..10}
do
    if [[ "$NUMBER" -eq 3 ]]; then
        echo "Skipping number 3"
        continue
    fi
 
    if [[ "$NUMBER" -eq 7 ]]; then
        echo "Reached 7. Stopping loop."
        break
    fi
 
    echo "Number: $NUMBER"
done
 
# -------------------------------
# 11. FUNCTIONS
# -------------------------------
 
show_disk() {
    echo
    echo "========== DISK USAGE =========="
    df -h /
}
 
show_memory() {
    echo
    echo "========== MEMORY USAGE =========="
    free -h
}
 
show_uptime() {
    echo
    echo "========== SYSTEM UPTIME =========="
    uptime
}
 
show_arguments() {
    echo
    echo "========== SCRIPT ARGUMENTS =========="
    echo "Script: $0"
    echo "Total arguments: $#"
 
    for ARGUMENT in "$@"
    do
        echo "Argument: $ARGUMENT"
    done
}
 
# -------------------------------
# 12. FUNCTION CALLS
# -------------------------------
 
show_disk
show_memory
show_uptime
show_arguments "$@"
 
# -------------------------------
# 13. PIPE AND REDIRECTION
# -------------------------------
 
echo
echo "========== FILESYSTEM SUMMARY =========="
 
df -h | grep '^/dev' | tee -a "$LOG_FILE"
 
# -------------------------------
# 14. FINAL LOGGING
# -------------------------------
 
log_message "SUCCESS" "Automation completed for $SERVER"
 
echo
echo "========================================"
echo "       AUTOMATION COMPLETED"
echo "Log file: $LOG_FILE"
echo "========================================"
 
exit 0
