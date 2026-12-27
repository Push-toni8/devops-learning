# Day 4 – Bash Functions and Automation

## Learning Objectives

- Understand Bash functions and reusable code.
- Pass arguments to functions and scripts.
- Handle multiple command-line arguments.
- Validate user input.
- Understand function return codes and script exit statuses.
- Build a reusable service-health monitoring script.

---

## 1. Bash Functions

A function is a reusable block of commands.

### Syntax

```bash
function_name() {
    # Commands
}

function_name
```

### Example

```bash
show_system_info() {
    echo "Current User: $(whoami)"
    echo "Current Date: $(date)"
    echo "Current Directory: $(pwd)"
}

show_system_info
```

Key concepts:
- `()` defines a function.
- `{}` contains the function body.
- Calling the function executes its commands.
- Defining a function does not execute it.

## 2. Function Arguments

Arguments allow functions to accept dynamic input.

```bash
check_service() {
    SERVICE="$1"
    echo "Checking service: $SERVICE"
}

check_service nginx
check_service cron
```

| Variable | Description |
|---|---|
| `$1` | First argument |
| `$2` | Second argument |
| `$@` | All arguments |
| `$#` | Number of arguments |

## 3. Command-Line Arguments

Example:

```bash
#!/bin/bash

echo "Script name: $0"
echo "First argument: $1"
echo "Second argument: $2"
echo "Total arguments: $#"
echo "All arguments: $@"
```

Execution:

```bash
./arguments.sh nginx cron ssh
```

Output:

```text
Script name: ./arguments.sh
First argument: nginx
Second argument: cron
Total arguments: 3
All arguments: nginx cron ssh
```

## 4. Difference Between "$@" and "$*"

| Expression | Behaviour |
|---|---|
| `"$@"` | Preserves each argument separately |
| `"$*"` | Combines all arguments into one word |

Example:

```bash
./script.sh nginx "azure monitor" docker
```

`"$@"` preserves three arguments:
1. nginx
2. azure monitor
3. docker

`"$*"` combines them into one string when quoted.

**Best practice:** Prefer `"$@"` when processing multiple arguments.

## 5. Input Validation

Use `-z` to check whether a string is empty.

```bash
if [ -z "$SERVICE" ]
then
    echo "Service name is required"
    return 1
fi
```

Use `$#` to validate the number of arguments.

```bash
if [ "$#" -eq 0 ]
then
    echo "Usage: $0 service1 service2"
    exit 2
fi
```

## 6. Function Return Codes

| Return code | Meaning |
|---|---|
| `return 0` | Success |
| `return 1` | Failure |
| `return 2` | Invalid service or input |

Capture the previous command's exit status using:

```bash
RESULT=$?
```

Important: Capture `$?` immediately after the command whose status you need.

A function can also be used directly in an `if` condition:

```bash
if check_service nginx
then
    echo "Service check successful"
else
    echo "Service check failed"
fi
```

## 7. Loops and Case Statements

### For loop

```bash
for SERVICE in "$@"
do
    echo "Checking: $SERVICE"
done
```

### Case statement

```bash
case "$STATUS" in
    1)
        echo "Service is inactive"
        ;;
    2)
        echo "Invalid service"
        ;;
esac
```

`case` allows different actions depending on the returned status code.

---

## 8. Practical Project – Service Health Checker

### File

`day4/bash-functions/service-checker.sh`

### Objective

Create a reusable script that:
- Accepts multiple service names.
- Checks whether services exist.
- Checks whether services are running.
- Counts running, stopped and invalid services.
- Generates a health summary.
- Returns appropriate exit codes.

### Main Function

```bash
check_service() {

    SERVICE="$1"

    if ! systemctl cat "$SERVICE" >/dev/null 2>&1
    then
        echo "[ERROR] $SERVICE does not exist"
        return 2
    fi

    if systemctl is-active --quiet "$SERVICE"
    then
        echo "[OK] $SERVICE is running"
        return 0
    else
        echo "[ALERT] $SERVICE exists but is not running"
        return 1
    fi
}
```

### Execution Examples

```bash
./service-checker.sh nginx cron
./service-checker.sh nginx cron ssh docker
./service-checker.sh invalidservice
```

### Final Exit Code Design

| Exit code | Meaning |
|---|---|
| `0` | All services healthy |
| `1` | One or more services inactive |
| `2` | Invalid service configuration or missing arguments |

### Testing Results

| Scenario | Expected result | Observed |
|---|---|---|
| Cron running | Healthy, exit 0 | Passed |
| Nginx and Cron running | Healthy, exit 0 | Passed in earlier tests |
| Nginx stopped | Unhealthy, exit 1 | Passed in earlier tests |
| SSH nonexistent | Invalid configuration, exit 2 | Passed |
| No arguments | Usage message, exit 2 | Passed |
| Mixed service states | Separate counters | Passed |

---

## 9. Key Commands Practised

```bash
chmod 755 script.sh
./script.sh
vim script.sh
systemctl is-active --quiet nginx
systemctl cat nginx
echo $?
```

## 10. Day 4 Completion Checklist

- [x] Bash functions
- [x] Function arguments
- [x] Command-line arguments
- [x] `$1`, `$2`, `$@`, `$#`
- [x] `"$@"` versus `"$*"`
- [x] Input validation
- [x] Return codes
- [x] For loops
- [x] Case statements
- [x] Service-existence validation
- [x] Service-health monitoring project
- [x] Testing and debugging

## 11. Lessons Learned

1. Functions improve code reusability.
2. Command-line arguments make scripts configurable.
3. Input validation prevents unexpected execution.
4. Return codes allow scripts to communicate success or failure.
5. Loops automate repetitive service checks.
6. Exit codes allow monitoring systems and CI/CD pipelines to interpret script results.

## 12. Next Learning Topics – Day 5

- Advanced Bash scripting.
- Arrays and string manipulation.
- File and directory checks.
- Logging and timestamps.
- Error handling.
- Improving the service-health checker with log files.
