Day 13 – Bash Shell Scripting and Linux Automation
1. Learning Objectives
The objective of this training is to develop practical Bash scripting skills for Linux system administration and infrastructure automation.
Topics covered:
Bash scripting fundamentals
Variables and user input
Command substitution and arithmetic
Conditional statements
case statements
for, while and until loops
break and continue
Functions and local variables
Arrays
Positional parameters and special arguments
Input validation
Error handling and exit status
Logging and output redirection
Linux system monitoring automation
2. Bash Script Fundamentals
Bash is a command-line interpreter and scripting language used to automate Linux administration tasks.
First Bash script
#!/bin/bash
 
echo "Linux Infrastructure Automation"
echo "Learning Bash Scripting"
Execute:
chmod +x first.sh
./first.sh
The first line is called the shebang. It identifies the interpreter used to execute the script.
Important commands
CommandPurposebash script.shExecute using Bashchmod +x script.shAdd execute permission./script.shExecute scriptbash -n script.shCheck syntaxbash -x script.shDebug executionecho $?Display previous command exit status
3. Variables and User Input
Variables store information for later use.
#!/bin/bash
 
SERVER="RHEL-SERVER01"
IP="192.168.1.10"
 
echo "Server: $SERVER"
echo "IP Address: $IP"
 
read -rp "Enter username: " USERNAME
 
echo "Username: $USERNAME"
Important points
Do not use spaces around = when assigning variables.
Use $VARIABLE to access a variable.
Use double quotes around variables to preserve spaces.
Use local for function-local variables.
4. Command Substitution and Arithmetic
Command substitution captures the output of a command.
HOSTNAME_VALUE=$(hostname)
CURRENT_DATE=$(date)
CURRENT_USER=$(whoami)
 
echo "$HOSTNAME_VALUE"
echo "$CURRENT_DATE"
echo "$CURRENT_USER"
Arithmetic:
A=100
B=50
 
echo $((A + B))
echo $((A - B))
echo $((A * B))
echo $((A / B))
Common arithmetic operators:
OperatorMeaning+Addition-Subtraction*Multiplication/Division%Modulus++Increment--Decrement
5. Conditional Statements
if / else
#!/bin/bash
 
read -rp "Enter a number: " NUMBER
 
if [[ "$NUMBER" -gt 10 ]]; then
    echo "Number is greater than 10."
else
    echo "Number is 10 or less."
fi
if / elif / else
#!/bin/bash
 
DISK_USAGE=85
 
if [[ "$DISK_USAGE" -ge 90 ]]; then
    echo "CRITICAL: Disk usage."
elif [[ "$DISK_USAGE" -ge 80 ]]; then
    echo "WARNING: Disk usage."
else
    echo "Disk usage is normal."
fi
Common comparison operators
OperatorMeaning-eqEqual-neNot equal-gtGreater than-ltLess than-geGreater than or equal-leLess than or equal=String equality!=String inequality-zString is empty-nString is not empty-fRegular file exists-dDirectory exists-ePath exists-rReadable-wWritable-xExecutable
Logical operators
if [[ "$NUMBER" -ge 1 && "$NUMBER" -le 100 ]]; then
    echo "Valid range"
fi
&&
means AND.
|| means OR.
! means NOT.
case statement
#!/bin/bash
 
read -rp "Enter operation (start/stop/status): " ACTION
 
case "$ACTION" in
    start)
        echo "Start operation selected."
        ;;
    stop)
        echo "Stop operation selected."
        ;;
    status)
        echo "Status operation selected."
        ;;
    *)
        echo "Invalid operation."
        ;;
esac
6. Bash Loops
Loops execute commands repeatedly.
for loop
for SERVER in server1 server2 server3
do
    echo "Checking $SERVER"
done
C-style for loop
for ((i=1; i<=5; i++))
do
    echo "Count: $i"
done
while loop
Executes while the condition is true.
COUNT=1
 
while [[ "$COUNT" -le 5 ]]
do
    echo "$COUNT"
    ((COUNT++))
done
until loop
Executes until the condition becomes true.
COUNT=1
 
until [[ "$COUNT" -gt 5 ]]
do
    echo "$COUNT"
    ((COUNT++))
done
break statement
Immediately exits the current loop.
for NUMBER in {1..10}
do
    if [[ "$NUMBER" -eq 6 ]]; then
        echo "Stopping at 6"
        break
    fi
 
    echo "$NUMBER"
done
continue statement
Skips the current iteration and proceeds to the next one.
for NUMBER in {1..10}
do
    if [[ "$NUMBER" -eq 5 ]]; then
        continue
    fi
 
    echo "$NUMBER"
done
Combined loop example
#!/bin/bash
 
echo "FOR LOOP"
 
for SERVER in server1 server2 server3
do
    echo "$SERVER"
done
 
echo "WHILE LOOP"
 
COUNT=1
 
while [[ "$COUNT" -le 5 ]]
do
    echo "$COUNT"
    ((COUNT++))
done
 
echo "UNTIL LOOP"
 
COUNT=1
 
until [[ "$COUNT" -gt 5 ]]
do
    echo "$COUNT"
    ((COUNT++))
done
 
echo "BREAK AND CONTINUE"
 
for NUMBER in {1..10}
do
    if [[ "$NUMBER" -eq 3 ]]; then
        continue
    fi
 
    if [[ "$NUMBER" -eq 7 ]]; then
        break
    fi
 
    echo "$NUMBER"
done
7. Bash Functions
Functions allow administrators to reuse commands without repeating code.
#!/bin/bash
 
show_hostname() {
    echo "Hostname: $(hostname)"
}
 
show_disk() {
    df -h /
}
 
show_memory() {
    free -h
}
 
show_hostname
show_disk
show_memory
Function arguments
show_server() {
    local SERVER="$1"
    local IP="$2"
 
    echo "Server: $SERVER"
    echo "IP: $IP"
}
 
show_server "RHEL-SERVER01" "192.168.1.10"
Function return and output
return provides an integer status code (normally 0–255).
echo prints output that can be captured.
get_hostname() {
    echo "$(hostname)"
}
 
HOST=$(get_hostname)
echo "$HOST"
 
check_user() {
    id "$1" >/dev/null 2>&1
    return $?
}
 
if check_user root; then
    echo "Root user exists."
fi
8. Bash Arrays
Arrays store multiple values in one variable.
SERVERS=("server1" "server2" "server3")
 
echo "${SERVERS[0]}"
echo "${SERVERS[1]}"
 
echo "All servers: ${SERVERS[@]}"
echo "Total servers: ${#SERVERS[@]}"
Loop through an array
for SERVER in "${SERVERS[@]}"
do
    echo "Checking $SERVER"
done
Add an array element
SERVERS+=("server4")
Important array syntax
SyntaxMeaning${ARRAY[0]}First element${ARRAY[@]}All elements${#ARRAY[@]}Number of elements${!ARRAY[@]}Array indexesARRAY+=(value)Add an element
Always quote "${ARRAY[@]}" to preserve each element as a separate argument.
9. Script Arguments and Positional Parameters
Arguments allow users to pass information when executing scripts.
Example:
./server_info.sh RHEL-SERVER01 192.168.1.10
Script:
#!/bin/bash
 
SERVER="$1"
IP="$2"
 
echo "Server: $SERVER"
echo "IP: $IP"
Complete argument reference
ArgumentMeaningExample$0Script name./server_info.sh$1First argumentRHEL-SERVER01$2Second argument192.168.1.10$3Third argumentThird supplied value$#Number of arguments2$@All arguments as separate values"RHEL-SERVER01" "192.168.1.10"$*All arguments as a combined listDepends on quoting$?Previous command exit status0$$Current shell process IDPID$!Last background process IDPID
Difference between $@ and $*
#!/bin/bash
 
echo "Using @"
 
for ARG in "$@"
do
    echo "$ARG"
done
 
echo "Using *"
 
for ARG in "$*"
do
    echo "$ARG"
done
With:
./arguments.sh "RHEL Server" Ubuntu
 
Argument validation
#!/bin/bash
 
if [[ $# -ne 2 ]]; then
    echo "Usage: $0 <server_name> <ip_address>"
    exit 1
fi
 
SERVER="$1"
IP="$2"
 
echo "Server: $SERVER"
echo "IP: $IP"
getopts example
For scripts requiring named options:
#!/bin/bash
 
while getopts ":s:u:" OPTION
do
    case "$OPTION" in
        s)
            SERVER="$OPTARG"
            ;;
        u)
            USERNAME="$OPTARG"
            ;;
        :)
            echo "Option -$OPTARG requires a value."
            exit 1
            ;;
        \?)
            echo "Invalid option: -$OPTARG"
            exit 2
            ;;
    esac
done
 
echo "Server: ${SERVER:-Not supplied}"
echo "User: ${USERNAME:-Not supplied}"
Execute:
./options.sh -s RHEL-SERVER01 -u itadmin
10. Input Validation and Error Handling
Input validation prevents scripts from running with missing or invalid information.
#!/bin/bash
 
if [[ $# -ne 1 ]]; then
    echo "Usage: $0 <username>"
    exit 1
fi
 
USERNAME="$1"
 
if [[ ! "$USERNAME" =~ ^[a-zA-Z0-9._-]+$ ]]; then
    echo "Invalid username format."
    exit 2
fi
 
if id "$USERNAME" >/dev/null 2>&1; then
    echo "User exists."
else
    echo "User does not exist."
    exit 3
fi
 
exit 0
Exit codes
Exit codeMeaning0Success1General error2Invalid usage or input126Command found but cannot execute127Command not found128+NOften indicates termination by signal N
Use:
echo $?
to inspect the exit status of the immediately preceding command.
Error handling with command checks
if ! command -v df >/dev/null 2>&1; then
    echo "df command not available."
    exit 1
fi
Do not assume every non-zero exit code means the same type of failure. Check the command documentation and handle expected errors appropriately.
11. Logging and Redirection
Logging records script activity for troubleshooting.
LOG_FILE="$HOME/linux-admin.log"
 
log_message() {
    local LEVEL="$1"
    local MESSAGE="$2"
 
    echo "$(date '+%F %T') [$LEVEL] $MESSAGE" | tee -a "$LOG_FILE"
}
 
log_message INFO "Script started."
log_message SUCCESS "System check completed."
log_message WARNING "Disk usage is high."
Redirection reference
OperatorFunction>Redirect stdout and overwrite>>Append stdout2>Redirect stderr2>>Append stderr&>Redirect stdout and stderr2>&1Redirect stderr to stdout``/dev/nullDiscard output
Examples:
df -h > disk-report.txt
 
date >> disk-report.txt
 
ls /invalid-path 2> error.log
 
df -h 2>&1 | tee disk-output.log
 
df -h | grep '^/dev'
12. Complete Linux Administration Automation Script
File: linux_admin_toolkit.sh
#!/bin/bash
 
set -o pipefail
 
LOG_FILE="$HOME/linux_admin_toolkit.log"
 
log_message() {
    local LEVEL="$1"
    local MESSAGE="$2"
 
    echo "$(date '+%F %T') [$LEVEL] $MESSAGE" |
        tee -a "$LOG_FILE"
}
 
if [[ $# -lt 1 || $# -gt 2 ]]; then
    echo "Usage: $0 <server_name> [username]"
    exit 1
fi
 
SERVER="$1"
USERNAME="${2:-$USER}"
 
if [[ ! "$SERVER" =~ ^[a-zA-Z0-9._-]+$ ]]; then
    echo "Invalid server name."
    exit 2
fi
 
if [[ ! "$USERNAME" =~ ^[a-zA-Z0-9._-]+$ ]]; then
    echo "Invalid username."
    exit 2
fi
 
log_message INFO "Automation started for $SERVER"
 
HOSTNAME_VALUE=$(hostname)
CURRENT_DATE=$(date)
CURRENT_USER=$(whoami)
 
echo "Server: $SERVER"
echo "Hostname: $HOSTNAME_VALUE"
echo "Current user: $CURRENT_USER"
echo "Date: $CURRENT_DATE"
 
echo "Arithmetic demonstration"
 
A=100
B=50
 
echo "Sum: $((A+B))"
echo "Difference: $((A-B))"
echo "Multiplication: $((A*B))"
 
echo "User verification"
 
if id "$USERNAME" >/dev/null 2>&1; then
    echo "User $USERNAME exists."
else
    echo "User $USERNAME does not exist."
    log_message WARNING "User $USERNAME not found."
fi
 
echo "Case demonstration"
 
case "$HOSTNAME_VALUE" in
    localhost)
        echo "Localhost detected."
        ;;
    *)
        echo "Hostname: $HOSTNAME_VALUE"
        ;;
esac
 
SERVERS=("server1" "server2" "server3" "server4")
 
echo "For loop"
 
for SERVER_NAME in "${SERVERS[@]}"
do
    echo "Checking $SERVER_NAME"
done
 
echo "While loop"
 
COUNT=1
 
while [[ "$COUNT" -le 5 ]]
do
    echo "$COUNT"
    ((COUNT++))
done
 
echo "Until loop"
 
COUNT=1
 
until [[ "$COUNT" -gt 5 ]]
do
    echo "$COUNT"
    ((COUNT++))
done
 
echo "Break and continue"
 
for NUMBER in {1..10}
do
    if [[ "$NUMBER" -eq 3 ]]; then
        continue
    fi
 
    if [[ "$NUMBER" -eq 7 ]]; then
        break
    fi
 
    echo "$NUMBER"
done
 
show_disk() {
    echo "Disk usage"
    df -h /
}
 
show_memory() {
echo "Disk usage"
    df -h /
}
 
show_memory() {
    echo "Memory usage"
    free -h
}
 
show_uptime() {
    echo "System uptime"
    uptime
}
 
show_arguments() {
    echo "Script: $0"
    echo "Total arguments: $#"
 
    for ARGUMENT in "$@"
    do
        echo "Argument: $ARGUMENT"
    done
}
 
show_disk
show_memory
show_uptime
show_arguments "$@"
 
echo "Filesystem summary"
 
df -h | grep '^/dev' | tee -a "$LOG_FILE"
 
log_message SUCCESS "Automation completed for $SERVER"
 
exit 0

Execute and verify
chmod 750 linux_admin_toolkit.sh
 
bash -n linux_admin_toolkit.sh
 
./linux_admin_toolkit.sh RHEL-SERVER01 root
 
echo $?
 
cat ~/linux_admin_toolkit.log
Note: The server name is a label in this local demonstration. It does not connect to a remote server or modify system configuration.

13. Troubleshooting Guide
Problem
Possible cause
Troubleshooting
Permission denied
Script lacks execute permission
chmod +x script.sh
Command not found
Typo or missing PATH
command -v command_name
Syntax error
Incorrect Bash syntax
bash -n script.sh
Unexpected end of file
Missing fi, done or }
Review block closures
Infinite loop
Counter not updated or condition incorrect
Check loop condition and increment
Wrong argument value
Incorrect positional parameter
Print $1, $2 and $#
Empty variable
Missing input or assignment
Use [[ -z "$VAR" ]]
Array value missing
Incorrect index
Check ${ARRAY[@]}
Function not found
Function not defined before call
Check function declaration
Log not created
Permission or incorrect path
ls -ld "$HOME"
User check fails
Username incorrect or account absent
id username
Disk command fails
Invalid mount or unavailable utility
Check df -h
Incorrect exit code
Later command overwrote $?
Save status immediately
Script behaves unexpectedly
Quoting or expansion problem

Run bash -x script.sh

Debugging commands
bash -n script.sh
bash -x script.sh
bash -v script.sh
shellcheck script.sh
ShellCheck is an optional static analysis tool. Install it through an approved repository if available.
Safe troubleshooting workflow
Check script syntax.
Inspect permissions.
Verify variables and arguments.
Run with Bash debug mode.
Inspect log files.
Test individual functions.
Verify the exit code.
Review the script before production use.

14. Practical Exercises
Exercise 1 – Server inventory
Create an array with five server names and print each name using a for loop.
Exercise 2 – User validation
Accept a username through $1 and verify it with id.
Exercise 3 – Disk monitoring
Display root filesystem usage using df -h /.
Exercise 4 – Memory monitoring
Display memory information using free -h.
Exercise 5 – Loop control
Print numbers from 1 to 20, skip 5 and stop at 15.
Exercise 6 – Logging
Create a timestamped log containing script start, system checks and completion.
Exercise 7 – Argument validation
Accept server name and IP address. Reject missing or invalid input.
Exercise 8 – Combined automation
Create a reusable Linux health-check script using functions, arrays, conditions and logging.

15. Interview Questions and Answers
Q1. What is Bash?
Bash stands for Bourne Again Shell. It is a command interpreter and scripting language used to execute commands and automate Linux administration.
Q2. What is a shebang?
The shebang identifies the interpreter used to execute a script.
Example:
#!/bin/bash
Q3. What is the difference between bash script.sh and ./script.sh?
bash script.sh explicitly invokes Bash. ./script.sh executes the file using its specified interpreter and requires execute permission.
Q4. What is a variable?
A variable stores data for use within a script.
SERVER="RHEL01"
Q5. What is command substitution?
It captures the output of a command.
HOSTNAME_VALUE=$(hostname)

Q**. How do you execute a Bash script?
bash script.sh
chmod +x script.sh
./script.sh
Q6. How do you check Bash script syntax?
bash -n script.sh
Q7. How do you debug a Bash script?
bash -x script.sh
The -x option displays commands as Bash executes them.
Q8. What is the purpose of set -x?
It enables execution tracing within a script.
Q9. What is the purpose of set -e?
It causes the shell to exit when a simple command fails, subject to Bash exceptions. It should be used carefully because it is not a complete error-handling solution.
Q10. What is the purpose of set -u?
It treats an unset variable as an error.
16. Variables and Command Substitution
Q11. How do you declare a variable?
SERVER="RHEL01"
Q12. Why should spaces not be used around =?
Because Bash interprets spaces as command separators during variable assignment.
Correct:
NAME="Linux"
Incorrect:
NAME = "Linux"
Q13. What is command substitution?
It captures command output into a variable.
HOSTNAME_VALUE=$(hostname)
Q14. What is the difference between single and double quotes?
Single quotes preserve literal text.
Double quotes allow variable and command expansion.
NAME="Linux"
 
echo '$NAME'
echo "$NAME"
Q15. What is arithmetic expansion?
It performs integer arithmetic inside Bash.
A=20
B=10
 
echo $((A+B))
Q16. How do you accept input from a user?
read -rp "Enter username: " USERNAME
Q17. What is a local variable?
A variable declared using local inside a function. It is scoped to that function.
my_function() {
    local MESSAGE="Hello"
    echo "$MESSAGE"
}
17. Conditions and Operators
Q18. What is the purpose of an if statement?
It executes commands based on whether a condition is true or false.
Q19. Difference between if and case?
if evaluates logical conditions. case selects a matching pattern from multiple alternatives.
Q20. Difference between -eq and =?
-eq compares integers.
= compares strings in test expressions.
Q21. What are logical operators?
&&: AND
||: OR
!: NOT
Q22. How do you check whether a file exists?
if [[ -f "/etc/passwd" ]]; then
    echo "File exists."
fi
Q23. How do you check whether a directory exists?
if [[ -d "/etc" ]]; then
    echo "Directory exists."
fi
Q24. How do you check whether a variable is empty?
if [[ -z "$USERNAME" ]]; then
    echo "Username is empty."
fi
18. Loops and Loop Control
Q25. What is a loop?
A loop repeatedly executes commands until its iteration or termination condition is met.
Q26. Difference between for and while?
for commonly iterates over a list or sequence. while executes repeatedly while its condition is true.
Q27. Difference between while and until?
while continues while a condition is true. until continues while a condition is false.
Q28. What is a C-style loop?
A loop that defines initialization, condition and increment in one expression.
for ((i=1; i<=5; i++))
do
    echo "$i"
done
Q29. What is break?
It immediately exits the current loop.
Q30. What is continue?
It skips the current iteration and moves to the next iteration.
Q31. Can loops be nested?
Yes. A loop can be placed inside another loop.
Q32. What causes an infinite loop?
Common causes include:
Incorrect loop condition.
Missing counter increment.
A condition that never becomes false.
Incorrect variable updates.
Q33. How do you stop an infinite loop?
Use Ctrl+C in the terminal, then inspect and correct the loop condition.
19. Functions and Arrays
Q34. What is a Bash function?
A reusable block of commands that performs a specific task.
Q35. Why use functions in automation?
Functions reduce duplicated code, improve readability and simplify maintenance.
Q36. How do you pass arguments to a function?
show_server() {
    echo "Server: $1"
}
 
show_server "RHEL01"
Q37. Difference between return and echo inside a function?
return supplies a function exit status. echo produces standard output that can be displayed or captured.
Q38. Difference between return and exit?
return exits the current function. exit terminates the script or shell.
Q39. What is a Bash array?
An array stores multiple values under one variable name.
SERVERS=("server1" "server2" "server3")
Q40. How do you access the first array element?
echo "${SERVERS[0]}"
Q41. How do you count array elements?
echo "${#SERVERS[@]}"
Q42. How do you iterate over an array?
for SERVER in "${SERVERS[@]}"
do
    echo "$SERVER"
done
Q43. What is the difference between indexed and associative arrays?
Indexed arrays use numeric indexes. Associative arrays use string keys.
Example associative array:
declare -A SERVER_IP
 
SERVER_IP[server1]="192.168.1.10"
SERVER_IP[server2]="192.168.1.20"
 
echo "${SERVER_IP[server1]}"
20. Script Arguments and Positional Parameters
Q44. What are positional parameters?
They are special variables containing arguments passed to a script or function.
Q45. Explain $0, $1, $2 and $3.
$0: Script name.
$1: First argument.
$2: Second argument.
$3: Third argument.
Q46. What does $# represent?
The total number of positional arguments.
Q47. Difference between $@ and $*?
Both represent all arguments.
When quoted:
"$@" preserves every argument separately.
"$*" combines all arguments into one string.
Q48. What does $? represent?
The exit status of the immediately preceding command.
Q49. What does $$ represent?
The process ID of the current shell.
Q50. What does $! represent?
The process ID of the most recently started background job.
Q51. What is getopts?
A Bash built-in used to process command-line options.
Example:
while getopts ":s:u:" OPTION
do
    case "$OPTION" in
        s) SERVER="$OPTARG" ;;
        u) USERNAME="$OPTARG" ;;
        \?) echo "Invalid option"; exit 1 ;;
        :) echo "Missing option value"; exit 1 ;;
    esac
done
Q52. Why is argument validation important?
It prevents scripts from processing missing, malformed or unexpected input.
21. Error Handling and Exit Codes
Q53. What is an exit status?
A numeric value returned by a command or script to indicate its execution result.
Q54. What does exit status 0 mean?
Successful execution.
Q55. What does a non-zero exit status mean?
An error or another unsuccessful execution result.
Q56. What are exit codes 126 and 127?
126: Command found but could not execute.
127: Command not found.
Q57. How do you check a command's exit status?
command_name
echo $?
Q58. Why should $? be captured immediately?
Because executing another command changes $?.
Q59. What does command -v do?
It checks how a command is resolved by the current shell.
command -v df
Q60. What is set -o pipefail?
It makes a pipeline return a failure status if a command in the pipeline fails, rather than relying only on the final command's status.
22. Logging, Pipes and Redirection
Q61. What is stdout?
Standard output, file descriptor 1, used for normal command output.
Q62. What is stderr?
Standard error, file descriptor 2, used for error messages.
Q63. Difference between > and >>?
> overwrites a file.
>> appends to a file.
Q64. What does 2> do?
Redirects standard error to a file or another destination.
Q65. What does 2>/dev/null do?
Discards standard error output.
Q66. What is a pipe?
A pipe sends the standard output of one command to the standard input of another.
df -h | grep '^/dev'
Q67. What is tee?
It displays output and writes it to a file simultaneously.
df -h | tee disk-report.txt
Q68. Why are logs important in enterprise environments?
Logs provide timestamps, execution history and diagnostic information for investigating automation failures.
Q69. What is log rotation?
A process that manages log file growth by rotating, compressing and removing old logs according to a retention policy.
23. Linux Infrastructure Automation Scenarios
Q70. How would you check disk usage using Bash?
df -h
For the root filesystem:
df -h /
Q71. How would you check memory usage?
free -h
Q72. How would you check system uptime?
uptime
Q73. How would you verify whether a Linux user exists?
id username
Q74. How would you check whether a service is running?
systemctl is-active sshd
Q75. How would you check whether a required command is installed?
command -v python3
Q76. How would you check a filesystem and report high usage?
df -P /
A script can parse the usage percentage and compare it against a defined warning threshold. The parsing should account for the filesystem output format.
Q77. How would you automate checks across multiple servers?
Use an array of hostnames, loop through each hostname, perform checks through an approved remote connection such as SSH, capture the result and record it in a log. Handle connection failures separately.
Q78. How would you protect credentials in a Bash script?
Avoid hardcoding passwords or private keys. Use approved SSH keys, restricted file permissions, secure secret-management systems and least-privilege accounts.
Q79. How would you schedule a Bash automation script?
Use cron or systemd timers, with appropriate logging, environment configuration and execution permissions.
Q80. How would you prepare a Bash script for production?
Validate all inputs.
Check required commands.
Handle expected failures.
Use appropriate exit codes.
Add structured logging.
Avoid unnecessary privileges.
Test in a non-production environment.
Document usage and recovery procedures.


24. Troubleshooting Questions and Solutions
Scenario 1: Permission denied
Problem:
bash: ./script.sh: Permission denied
Cause: Execute permission is missing or filesystem execution is restricted.
Solution:
chmod +x script.sh
./script.sh
If necessary, check mount options and file permissions.
Scenario 2: Command not found
Problem:
command not found
Possible causes:
Command is not installed.
PATH is incorrect.
Command spelling is incorrect.
Solution:
command -v command_name
echo "$PATH"
Scenario 3: Syntax error
Problem:
syntax error near unexpected token
Solution:
bash -n script.sh
bash -x script.sh
Check quotes, brackets, fi, done and function braces.
Scenario 4: Infinite loop
Problem: Script never stops.
Solution:
Ctrl+C
Review the condition and counter increment.
Scenario 5: Argument is missing
Problem: Script runs without the required username or server name.
Solution:
if [[ $# -lt 1 ]]; then
    echo "Usage: $0 <username>"
    exit 1
fi
Scenario 6: Incorrect argument containing spaces
Problem: One argument is interpreted as multiple values.
Solution:
Quote the argument:
./script.sh "RHEL Production Server"
Use "$@" when forwarding all arguments.
Scenario 7: Log file is not created
Possible causes:
Incorrect file path.
Insufficient write permission.
Missing parent directory.
Solution:
touch "$HOME/test.log"
ls -l "$HOME/test.log"

Scenario 8: Function returns the wrong value
Cause: Confusing standard output with a return status.
Solution:
Use echo for data output and return for success or failure status.
Scenario 9: Array element is missing
Cause: Incorrect index or array expansion.
Solution:
declare -p SERVERS
echo "${SERVERS[@]}"
echo "${#SERVERS[@]}"
Scenario 10: Pipeline reports success even though an earlier command failed
Solution:
set -o pipefail
Then inspect the pipeline's exit status.


25. Practical Interview Coding Exercises
Exercise 1: Check user existence
Write a script accepting a username as $1. Verify the user with id and return a suitable exit code.
Exercise 2: Disk usage alert
Write a script that checks root filesystem usage and prints NORMAL, WARNING or CRITICAL based on configurable thresholds.
Exercise 3: Server inventory
Create an array containing five server names and display each using a for loop.
Exercise 4: Loop control
Print numbers from 1 to 20, skip 5 and stop at 15.
Exercise 5: Function-based monitoring
Create separate functions for disk, memory and uptime checks.
Exercise 6: Argument processing
Accept a server name and username. Reject missing or invalid arguments.
Exercise 7: Logging
Create a timestamped log with INFO, WARNING and ERROR messages.
Exercise 8: Service status
Accept a service name as an argument and check its local systemd status without starting or stopping it.
Exercise 9: File validation
Accept a file path and check whether it exists, is readable and is a regular file.
Exercise 10: Combined infrastructure toolkit
Combine argument validation, functions, arrays, loops, monitoring commands, logging and error handling into one script.

