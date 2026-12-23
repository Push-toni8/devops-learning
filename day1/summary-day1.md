# Day 1 – Linux Fundamentals

## 1. Learning Objectives
- Understand Linux filesystem navigation.
- Learn file and directory management.
- Understand Linux permissions.
- Practise log analysis.
- Monitor processes and system resources.
- Understand Linux services and systemd.
- Install and manage an Nginx web server.

## 2. Linux Commands Practised

| Command | Purpose |
|---|---|
| `pwd` | Display current directory |
| `ls -l` | List files with details |
| `cd` | Change directory |
| `mkdir -p` | Create directories |
| `touch` | Create empty files |
| `find` | Search files and directories |
| `cat` | Display file contents |
| `grep` | Search text |
| `tail -f` | Monitor logs continuously |
| `wc -l` | Count lines |
| `cp` | Copy files |
| `chmod` | Change permissions |
| `ps aux` | List running processes |
| `top` | Monitor processes |
| `free -h` | Check memory |
| `df -h` | Check filesystem space |
| `du -sh` | Check directory size |
| `kill` | Terminate a process |

## 3. Linux File Permissions

Practised:
- `chmod 644`
- `chmod 755`
- `chmod 750`

Permission meanings:
- r = Read
- w = Write
- x = Execute

## 4. Log Analysis

Created a sample application log and practised:

- Searching ERROR entries using grep.
- Counting errors using grep -c.
- Counting log lines using wc -l.
- Monitoring logs using tail -f.
- Displaying recent entries using tail -n.
- Copying log backups using cp.

## 5. Process Monitoring

Practised:
- `ps aux`
- `top`
- `pgrep`
- `kill`
- `free -h`
- `df -h`
- `du -sh`

Learned how to inspect running processes, memory utilisation and filesystem usage.

## 6. Linux Services and systemd

Learned:
- What systemd does.
- How systemctl manages services.
- How to check service status.
- How to start, stop and restart services.
- How to inspect service logs using journalctl.

Investigated failed WSL services:
- getty@tty1.service
- systemd-binfmt.service

Observed that WSL has some differences from conventional Linux servers.

## 7. Nginx Installation and Testing

Installed Nginx using:

`sudo apt install nginx -y`

Practised:
- Checking Nginx service status.
- Starting and stopping Nginx.
- Restarting Nginx.
- Testing HTTP connectivity using curl.
- Understanding localhost and port 80.

## 8. HTTP Status Codes

- HTTP 200: Successful request.
- HTTP 500: Internal server error.

Learned that an active service does not necessarily mean the application is healthy.

## 9. Key Takeaways

- Linux command-line fundamentals.
- Basic server administration.
- Log analysis and troubleshooting.
- Process and resource monitoring.
- Service management.
- Basic web-server operations.

## 10. Practical Environment

- OS: Ubuntu 24.04 LTS
- Platform: WSL2
- Editor: Visual Studio Code
- Version Control: Git and GitHub
- Web Server: Nginx

**Status: Day 1 practical exercises completed.**