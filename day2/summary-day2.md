# Day 2 – Linux Administration & Troubleshooting

## Learning Objectives

Practised Linux user and group management, file ownership, permissions, package management, environment variables, disk management and log investigation.

---

## 1. User and Group Management

### Commands practised

| Command | Purpose |
|---|---|
| `whoami` | Display current username |
| `id` | Display UID, GID and group memberships |
| `groups` | Display user groups |
| `sudo useradd -m testuser` | Create a user with a home directory |
| `sudo passwd testuser` | Set or change user password |
| `sudo groupadd developers` | Create a group |
| `sudo usermod -aG developers testuser` | Add user to supplementary group |
| `sudo gpasswd -d testuser developers` | Remove user from a group |
| `getent group developers` | Retrieve group information |
| `cat /etc/passwd` | View local user account information |
| `cat /etc/group` | View local group information |

### Practical exercises

- Created Linux user `testuser`.
- Created group `developers`.
- Added and removed `testuser` from `developers`.
- Practised granting and revoking sudo group membership.
- Verified user and group information using `id`, `groups` and `getent`.
- Removed the test user after completing the exercises.

**Key learning:** Linux uses UID and GID to identify users and groups. Supplementary groups provide additional access permissions.

---

## 2. File Ownership and Permissions

### Commands practised

| Command | Purpose |
|---|---|
| `ls -l` | View file permissions and ownership |
| `chmod` | Modify file permissions |
| `chown` | Change file owner and group |
| `chgrp` | Change group ownership |
| `sudo -u` | Execute a command as another user |

### Permission values

| Permission | Numeric value |
|---|---:|
| Read (r) | 4 |
| Write (w) | 2 |
| Execute (x) | 1 |

### Permission examples

- `chmod 755 file` – Owner gets full permissions; group and others get read and execute.
- `chmod 700 file` – Only the owner gets access.
- `chmod 600 file` – Owner gets read and write permissions.

### Practical exercises

Created `app.log` and `deploy.sh`.

Changed ownership and group:

```bash
sudo chown testuser:testuser app.log
sudo chgrp developers app.log
```

Changed permissions:

```bash
sudo chmod 600 app.log
chmod 755 deploy.sh
```

Tested access:

```bash
sudo -u testuser cat app.log
sudo -u devops cat app.log
```

Observed `Permission denied` when `devops` attempted to read a file restricted to its owner.

**Key learning:** Linux permissions are evaluated based on the process's effective user and group identities.

---

## 3. Package Management – APT and DPKG

### Commands practised

| Command | Purpose |
|---|---|
| `sudo apt update` | Refresh package indexes |
| `sudo apt upgrade` | Upgrade installed packages |
| `apt search` | Search available packages |
| `apt show` | Display package information |
| `sudo apt install tree` | Install a package |
| `sudo apt remove` | Remove a package |
| `apt list --installed` | List installed packages |
| `apt list --upgradable` | List packages with available upgrades |
| `dpkg -l` | Check package installation status |
| `sudo dpkg -i package.deb` | Install a local `.deb` package |

### Practical exercises

- Inspected Nginx package information using `apt show nginx`.
- Verified the `tree` package installation.
- Checked package status using `dpkg -l tree`.
- Refreshed package indexes using `apt update`.
- Identified four available package upgrades.
- Executed `apt upgrade` and observed the package upgrade process.

**Key learning:**

- APT is a higher-level package manager that resolves dependencies.
- DPKG is a lower-level Debian package management tool.
- `apt update` refreshes package information.
- `apt upgrade` installs available updates.

---

## 4. Environment Variables

### Commands practised

| Command | Purpose |
|---|---|
| `echo $VARIABLE` | Display variable value |
| `export` | Export a variable to child processes |
| `printenv` | Display environment variables |
| `unset` | Remove a variable |
| `which` | Locate a command executable |
| `source ~/.bashrc` | Reload Bash configuration |

### Important environment variables

| Variable | Purpose |
|---|---|
| `HOME` | User home directory |
| `USER` | Current username |
| `PATH` | Command search directories |
| `SHELL` | Configured shell |
| `PWD` | Current working directory |

### Practical exercises

Created application variables:

```bash
export APP_ENV="development"
export APP_PORT="8080"
```

Verified them:

```bash
printenv APP_ENV
printenv APP_PORT
```

Created `app.sh`:

```bash
#!/bin/bash

echo "Application Environment: $APP_ENV"
echo "Application Port: $APP_PORT"
```

Executed it:

```bash
bash app.sh
```

Also practised:

```bash
unset APP_PORT
./app.sh
```

Observed that the port value was blank after removing the variable.

### Persistent environment variables

Added variables to `~/.bashrc`:

```bash
export APP_ENV="development"
export APP_PORT="8080"
```

Reloaded the configuration:

```bash
source ~/.bashrc
```

Verified both variables and successfully executed `app.sh`.

**Key learning:** Exported environment variables are inherited by child processes. `.bashrc` can configure persistent variables for interactive Bash sessions.

---

## 5. Disk Management

### Commands practised

| Command | Purpose |
|---|---|
| `df -h` | Display filesystem capacity and usage |
| `du -sh` | Display directory size summary |
| `du -h --max-depth=1` | Display immediate subdirectory sizes |
| `find` | Search files and directories |
| `lsblk` | Display block devices and mount points |

### Practical exercises

Checked filesystem usage:

```bash
df -h
```

Observed:
- Linux root filesystem usage was approximately 1%.
- Windows C: drive usage was approximately 73%.

Checked project size:

```bash
du -sh ~/devops-learning
```

Result: approximately 392 KB.

Identified large directories:

```bash
du -h --max-depth=1 ~
```

Searched for files larger than 1 MB:

```bash
find ~/devops-learning -type f -size +1M
```

Inspected block devices:

```bash
lsblk
```

**Key learning:** `df` reports filesystem utilisation, while `du` reports file and directory space consumption. `lsblk` displays block-device information.

---

## 6. Standard Input, Output and Error Redirection

### File descriptors

| Stream | File descriptor |
|---|---:|
| stdin | 0 |
| stdout | 1 |
| stderr | 2 |

### Commands practised

```bash
command 2>/dev/null
command 1>/dev/null
command > /dev/null 2>&1
```

**Key learning:** `/dev/null` discards redirected output. File descriptor 2 represents standard error, while 1 represents standard output.

---

## 7. Production Disk Troubleshooting

### Scenario

A Linux application server reports high disk utilisation, and the application starts failing to write logs.

The investigation involved identifying the affected filesystem, locating large directories and inspecting log files.

### Investigation commands

Check filesystem usage:

```bash
df -h
```

Identify large directories:

```bash
sudo du -h --max-depth=1 /var 2>/dev/null | sort -hr | head
```

Check total log directory size:

```bash
sudo du -sh /var/log
```

Result observed:

```text
79M    /var/log
```

List log files:

```bash
sudo find /var/log -type f
```

Find files larger than 1 MB:

```bash
sudo find /var/log -type f -size +1M -exec ls -lh {} \;
```

### Findings

- `/var/log` occupied approximately 79 MB.
- Multiple files larger than 1 MB were found.
- Many large files were stored under `/var/log/journal/`.
- The journal files were owned by `root` and associated with the `systemd-journal` group.
- Several displayed journal files were approximately 8 MB each.

### Understanding systemd-journald

`systemd-journald` collects and stores system logs.

It records information such as:
- Service startup and shutdown events.
- System and application messages.
- Kernel messages.
- Errors and warnings.
- Boot-related events.

Journal files are binary and should be inspected using `journalctl`, not ordinary text editors.

### Further investigation commands

```bash
journalctl --disk-usage
journalctl -n 20 --no-pager
journalctl -b -p err --no-pager
journalctl -u nginx -n 20 --no-pager
```

Inspect journal configuration:

```bash
grep -v '^#' /etc/systemd/journald.conf
```

**Note:** These are additional commands to practise during journal investigation.

**Key learning:** Before deleting logs, investigate their size, retention policy, rotation configuration and application dependencies. Never blindly delete active production logs.

---

## 8. Production and DevOps Relevance

These concepts are useful for:

- Managing Linux server accounts and access.
- Troubleshooting permission-related application failures.
- Installing and patching software packages.
- Configuring application environments.
- Investigating filesystem utilisation.
- Diagnosing disk-space issues.
- Inspecting systemd journal logs.
- Understanding Linux command output and redirection.


## Key Takeaway

Day 2 strengthened practical Linux administration skills, particularly access control, package management, environment configuration, storage investigation and log analysis.

These fundamentals are essential for DevOps and SRE operations.
