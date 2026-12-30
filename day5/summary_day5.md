# Day 5 – Bash Scripting: Arrays, String Manipulation and Monitoring

## 1. Bash Arrays
- Declaring arrays using `SERVICES=("nginx" "cron" "ssh")`.
- Accessing individual elements using `${SERVICES[0]}`.
- Accessing all elements using `${SERVICES[@]}`.
- Getting the number of elements using `${#SERVICES[@]}`.
- Iterating through arrays using `for SERVICE in "${SERVICES[@]}"`.

## 2. String Manipulation
- Getting string length using `${#VARIABLE}`.
- Extracting characters using `${VARIABLE:START:LENGTH}`.
- Replacing text using `${VARIABLE/OLD/NEW}`.
- Comparing strings using `=` and `!=`.

## 3. File and Directory Checks
- `-f`: Checks whether a regular file exists.
- `-d`: Checks whether a directory exists.
- `-e`: Checks whether a file or directory exists.
- `-r`: Checks read permission.
- `-w`: Checks write permission.
- `-x`: Checks execute permission.
- `-s`: Checks whether a file exists and is not empty.

## 4. Logging and Timestamps
- Generating timestamps using `date`.
- Formatting timestamps using `date +"%Y-%m-%d %H:%M:%S"`.
- Appending log entries using `>>`.
- Monitoring logs using `tail -f`.
- Viewing recent entries using `tail -n`.

## 5. Error Handling
- Checking command exit status using `$?`.
- Using `touch` to create log files.
- Validating whether log files are accessible.
- Displaying meaningful error messages.
- Returning appropriate exit codes using `exit`.

## 6. Practical Project: Application Health Monitor

Created `application-monitor.sh` with:

- An array containing multiple service names.
- A reusable logging function.
- Timestamped log entries.
- Service validation and health checks.
- Running, stopped and invalid service counters.
- A final health-check summary.

### Test Results

| Metric | Result |
|---|---:|
| Total services | 5 |
| Running | 2 |
| Stopped | 0 |
| Invalid | 3 |

Log file: `application-monitor.log`

## 7. Key Learning

Bash arrays, functions, loops, conditionals, file checks, logging and error handling can be combined to automate routine Linux administration and service monitoring tasks.

## Day 5 Status

Practical exercises completed. Application health monitor tested successfully.
