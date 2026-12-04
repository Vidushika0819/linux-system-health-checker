
# Linux System Health Checker

A Bash-based monitoring tool that checks essential Linux system resources, identifies potential issues, and generates logs and reports automatically.

## Project Overview

The Linux System Health Checker is a beginner-friendly DevOps project developed using Bash scripting on Ubuntu Linux (WSL2).

It monitors important system resources and displays their usage levels. It also provides health alerts when resource usage reaches a defined threshold.

The script can run manually or automatically using Cron.

## Project Screenshot

The following screenshot shows the Linux System Health Checker running on Ubuntu Linux.

![Linux System Health Checker](screenshots/system-health-check.png)

## Sample Output

When the script runs, it displays system information, resource usage, and health alerts.

```text
============================================
          LINUX SYSTEM HEALTH CHECK
============================================

Hostname           : DESKTOP-4N8OAKH
Operating System   : Ubuntu 26.04.1 LTS
Kernel Version     : 6.18.58.1-microsoft-standard-WSL2
Current Date       : Example date and time
System Uptime      : Example uptime

CPU Usage          : 0.25%
Total RAM          : 3.66 GiB
Used RAM           : 0.38 GiB
Available RAM      : 3.28 GiB
RAM Usage          : 10.41%

Total Disk         : 1006.85 GiB
Used Disk          : 1.56 GiB
Available Disk     : 954.08 GiB
Disk Usage         : 1%

============================================
          SYSTEM HEALTH ALERTS
============================================

CPU Status        : HEALTHY
RAM Status        : HEALTHY
Disk Status       : HEALTHY
```

## Features

- System information monitoring
- CPU usage monitoring
- RAM usage monitoring
- Disk usage monitoring
- System health alerts
- Automatic log generation
- System report generation
- Scheduled monitoring using Cron

## Technologies Used

- Linux (Ubuntu)
- Bash Scripting
- Git
- Cron
- AWK
- Linux system files (`/proc`)

## Project Structure

```text
linux-system-health-checker/
├── .gitignore
├── README.md
├── system_health.sh
└── screenshots/
    └── system-health-check.png
```

Logs and reports are generated automatically when the script runs. They are excluded from Git tracking.

## Requirements

- Ubuntu Linux or another compatible Linux distribution
- Bash
- Cron (for scheduled monitoring)

## Installation and Usage

### 1. Clone the repository

```bash
git clone https://github.com/Vidushika0819/linux-system-health-checker.git
```

### 2. Navigate to the project directory

```bash
cd linux-system-health-checker
```

### 3. Give execution permission

```bash
chmod +x system_health.sh
```

### 4. Run the script

```bash
./system_health.sh
```

## Automated Monitoring Using Cron

To run the system health checker every five minutes:

Open the crontab editor:

```bash
crontab -e
```

Add this entry:

```bash
*/5 * * * * cd /home/c_tech/linux-system-health-checker && ./system_health.sh
```

Replace the example path with your actual project directory.

## Monitoring Thresholds

The project checks whether CPU, RAM, and disk usage reach 80%.

| Resource | Warning Threshold |
|---|---:|
| CPU Usage | 80% |
| RAM Usage | 80% |
| Disk Usage | 80% |

## What I Learned

- Linux command-line operations
- Bash scripting and variables
- CPU, memory, and disk monitoring
- Conditional statements and calculations
- Log management
- Report generation
- Cron job scheduling
- Git and GitHub project management

## Author

Created as a hands-on DevOps learning project.

