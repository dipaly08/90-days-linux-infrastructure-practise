#!/bin/bash
 
# Day 13 - Part 3
# Demonstration of for, while, until and break loops
 
echo "=================================="
echo "       BASH LOOP DEMONSTRATION"
echo "=================================="
 
# 1. FOR LOOP
echo
echo "1. FOR LOOP"
for server in server1 server2 server3 server4
do
    echo "Checking $server"
done
 
# 2. WHILE LOOP
echo
echo "2. WHILE LOOP"
count=1
 
while [ "$count" -le 5 ]
do
    echo "While loop count: $count"
    ((count++))
done
 
# 3. UNTIL LOOP
echo
echo "3. UNTIL LOOP"
count=1
 
until [ "$count" -gt 5 ]
do
    echo "Until loop count: $count"
    ((count++))
done
 
# 4. BREAK STATEMENT
echo
echo "4. BREAK STATEMENT"
 
for number in {1..10}
do
    if [ "$number" -eq 6 ]; then
        echo "Number 6 reached. Stopping loop."
        break
    fi
 
    echo "Number: $number"
done
 
echo
echo "=================================="
echo "       SCRIPT COMPLETED"
echo "=================================="

