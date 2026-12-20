# Linux Health Reporter

## Project Overview

Linux Health Reporter is a simple Bash scripting project that monitors the health of a Linux system.

It checks CPU usage, memory usage, disk space and failed services. It also displays warning alerts when resource usage crosses predefined limits.

## Features

- Checks CPU usage.
- Monitors memory usage.
- Checks disk space.
- Detects failed system services.
- Generates warning alerts.
- Supports automatic execution using Crontab.

## Technologies Used

- Linux (Ubuntu)
- Bash Scripting
- Git and GitHub
- Crontab

## Alert Thresholds

| Resource | Alert Limit |
|---|---:|
| CPU Usage | Above 80% |
| Memory Usage | Above 85% |
| Disk Usage | Above 90% |
| Failed Services | More than 0 |

## How to Run

1. Clone the repository:

   ```bash
   git clone https://github.com/YOUR-USERNAME/linux-health-reporter.git
   ```

2. Enter the project directory:

   ```bash
   cd linux-health-reporter
   ```

3. Give execution permission:

   ```bash
   chmod +x health_check.sh
   ```

4. Run the script:

   ```bash
   ./health_check.sh
   ```

## Automate Using Crontab

Open crontab:

```bash
crontab -e
```

Add this line to run the script every 5 minutes:

```bash
*/5 * * * * /bin/bash /home/YOUR-USERNAME/linux-health-reporter/health_check.sh >> /home/YOUR-USERNAME/server-health.log 2>&1
```

Replace `YOUR-USERNAME` with your Linux username.

## Project Status

Completed basic Linux server health monitoring and scheduled execution using Crontab.

## Author

LIYANA ZAIB N
