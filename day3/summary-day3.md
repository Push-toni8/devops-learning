# Day 3 – Bash Scripting and Automation

## 1. Topics Covered

- Bash scripting fundamentals
- Shebang (`#!/bin/bash`)
- Script permissions (`chmod`)
- Variables and variable expansion
- Shell variables vs environment variables
- `export` and child processes
- User input using `read` and `read -p`
- Comments using `#`
- Conditional statements (`if`, `elif`, `else`, `fi`)
- String and numeric comparison operators
- Exit statuses and `$?`
- For loops
- While loops
- Linux service health monitoring

## 2. Important Commands and Concepts

| Command / Syntax | Purpose |
|---|---|
| `chmod 755 script.sh` | Make script executable |
| `./script.sh` | Execute a script |
| `export VAR=value` | Export environment variable |
| `read -p` | Accept user input |
| `unset VAR` | Remove a variable |
| `exit 0` | Successful script termination |
| `exit 1` | Error termination |
| `echo $?` | Display previous command's exit status |
| `systemctl is-active nginx` | Check Nginx service state |
| `sleep 5` | Pause execution for five seconds |

### Comparison Operators

| Operator | Meaning |
|---|---|
| `=` | String equality |
| `!=` | String inequality |
| `-eq` | Equal |
| `-ne` | Not equal |
| `-gt` | Greater than |
| `-lt` | Less than |
| `-ge` | Greater than or equal |
| `-le` | Less than or equal |

## 3. Scripts Created

### app-info.sh
- Accepts application name, environment and port.
- Uses variables and user input.
- Validates environment using conditional statements.
- Identifies standard HTTP (80), HTTPS (443) and custom ports.

### for-loop.sh
- Checks multiple Linux services.
- Uses a `for` loop with `systemctl`.
- Reports whether services are running.

### nginx-health.sh
- Checks Nginx service status.
- Uses `if/else` and `systemctl is-active --quiet`.
- Returns appropriate exit codes.

### nginx-monitor.sh
- Continuously monitors Nginx.
- Uses `while true`.
- Checks service status every five seconds.
- Detects service failure and recovery.

## 4. Important Learnings

1. Bash uses exit status `0` for success and non-zero for failure.
2. Exported variables are inherited by child processes.
3. `$VARIABLE` retrieves a variable's value.
4. `elif` supports multiple conditional branches.
5. A `for` loop iterates over a list of items.
6. A `while` loop continues while its condition remains true.
7. A missing counter increment can cause an infinite loop.
8. Commands can be used directly as conditions in Bash.
9. `Ctrl + C` interrupts a running foreground process.

## 5. Practical SRE Application

Built a basic Nginx monitoring script that:
- Checks service availability.
- Reports healthy and unhealthy states.
- Repeats checks at five-second intervals.
- Detects service failure and subsequent recovery.

Tested by stopping and restarting Nginx.

**Environment status:** Nginx restored and verified active at the end of the session.
