# Day 07 — Linux Process Management & Troubleshooting
 
## 1. Objectives
- Understand Linux processes and PIDs.
- Inspect process hierarchy and states.
- Manage processes using signals.
- Understand process priority.
- Investigate zombie and orphan processes.
- Troubleshoot CPU, memory and system load.
 
## 2. Process inspection
 
```bash
ps
ps -ef
ps aux
pstree -p
pgrep -a sshd
pidof sshd
```
 
## 3. Process resource analysis
 
```bash
top
uptime
free -h
vmstat 1 5
ps aux --sort=-%cpu | head -10
ps aux --sort=-%mem | head -10
```
 
## 4. Process states
 
| State | Description |
|---|---|
| R | Running or runnable |
| S | Interruptible sleep |
| D | Uninterruptible sleep |
| T | Stopped |
| Z | Zombie |
| I | Idle kernel thread |
 
## 5. Process signals
 
```bash
kill -l
kill -TERM PID
kill -STOP PID
kill -CONT PID
kill -KILL PID
```
 
Prefer SIGTERM before SIGKILL.
 
## 6. Process priority
 
```bash
nice -n 10 sleep 300 &
renice 15 -p PID
ps -eo pid,ni,pri,comm
```
 
Nice values range from -20 to 19.
 
## 7. Zombie investigation
 
```bash
ps -eo pid,ppid,stat,comm | awk '$3 ~ /^Z/'
pstree -p
```
 
A zombie has already exited. Investigate its parent.
 
## 8. Memory investigation
 
```bash
free -h
cat /proc/meminfo
swapon --show
ulimit -a
```
 
## 9. Enterprise troubleshooting
1. Identify the reported symptom.
2. Check uptime and load average.
3. Inspect CPU and memory utilization.
4. Identify resource-heavy processes.
5. Inspect PID, PPID and process state.
6. Check application and system logs.
7. Apply an approved corrective action.
8. Verify recovery and document findings.
 
## 10. Important operational precautions
- Do not kill an unknown production process.
- Prefer graceful termination.
- Confirm PID and command before sending signals.
- Do not kill zombie processes directly.
- Investigate resource trends before changing priorities.
- Document the incident and recovery.
 
## 11. Interview questions
 
**Q1. What is a PID?**  
A: A Process ID uniquely identifies a process.
 
**Q2. What is the difference between SIGTERM and SIGKILL?**  
A: SIGTERM requests graceful termination; SIGKILL forces termination.
 
**Q3. What is a zombie process?**  
A: An exited process whose parent has not collected its exit status.
 
**Q4. What is an orphan process?**  
A: A child process whose parent has exited.
 
**Q5. What is nice?**  
A: It starts a process with a selected nice value.
 
**Q6. What does renice do?**  
A: It changes the nice value of an existing process.
 
**Q7. How do you investigate high CPU?**  
A: Use uptime, top and ps to identify resource-intensive processes.
 
**Q8. How do you investigate memory usage?**  
A: Use free, /proc/meminfo and process memory statistics.
 
**Q9. Can you kill a zombie process?**  
A: No. Investigate its parent and process reaping.
 
**Q10. What does D state mean?**  
A: Uninterruptible sleep, often associated with I/O wait.
