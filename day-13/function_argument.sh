#!/bin/bash
 
# Day 13 - Part 4
# Bash Functions, Arrays and Arguments
 
echo "================================"
echo " BASH FUNCTIONS AND ARGUMENTS"
echo "================================"
 
# Function 1: Display server information
show_server() {
    echo "Server Name: $1"
    echo "IP Address: $2"
}
 
# Function 2: Display all arguments
show_arguments() {
    echo "Total Arguments: $#"
 
    for argument in "$@"
    do
        echo "Argument: $argument"
    done
}
 
# Function 3: Check user
check_user() {
    local username="$1"
 
    if id "$username" >/dev/null 2>&1; then
        echo "User $username exists."
    else
        echo "User $username does not exist."
    fi
}
 
# Function 4: Display server array
show_servers() {
    local servers=("server1" "server2" "server3")
 
    echo "Server List:"
 
    for server in "${servers[@]}"
    do
        echo "$server"
    done
}
 
# Main program
echo
echo "1. SERVER INFORMATION"
show_server "RHEL-SERVER01" "192.168.1.10"
 
echo
echo "2. SCRIPT ARGUMENTS"
show_arguments "$@"
 
echo
echo "3. USER CHECK"
check_user "root"
 
echo
echo "4. SERVER ARRAY"
show_servers
 
echo
echo "Script completed."
