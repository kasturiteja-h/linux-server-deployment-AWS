# Linux Server Deployment and Administration on AWS

> Deployed and administered a production-ready Ubuntu server on AWS EC2 with automated monitoring, backup automation, and Apache web hosting.

---

## Project Overview

This project demonstrates real-world Linux server administration on AWS cloud infrastructure. It covers EC2 instance setup, Apache web server deployment, Bash scripting for automation, cron job scheduling, and system monitoring — all done manually via SSH on an Ubuntu server.

---

## Tech Stack

| Category        | Tools / Services                        |
|----------------|-----------------------------------------|
| Cloud           | AWS EC2 (t3.micro), Security Groups     |
| OS              | Ubuntu (Linux)                          |
| Web Server      | Apache2                                 |
| Scripting       | Bash                                    |
| Automation      | Cron Jobs                               |
| Monitoring      | `top`, `free`, `df`, `ss`, `systemctl`  |
| Access          | SSH, Key Pair (.pem)                    |

---

##  Steps Performed

### 1. Launch EC2 Instance
- Launched a **t3.micro** Ubuntu instance on AWS EC2
- Configured **Security Group** with:
  - Port **22** (SSH) — for remote access
  - Port **80** (HTTP) — for web traffic
- Connected via SSH:
```bash
ssh -i your-key.pem ubuntu@<public-ip>
```

---

### 2. Install and Configure Apache Web Server
```bash
sudo apt update
sudo apt install apache2 -y
sudo systemctl enable apache2
sudo systemctl start apache2
sudo systemctl status apache2
```
- Created a simple HTML page at `/var/www/html/index.html`
- Verified by accessing `http://<public-ip>` in browser

---

### 3. Bash Script — System Monitor (`monitor.sh`)
```bash
#!/bin/bash
########author: tejak
##########version: 1.0
echo "=============System Report==============="
echo "Date: $(date)"
echo "------------------------------------------"

echo "CPU Usage:"
top -bn1

echo "Memory Usage:"
free -m

echo "Disk Usage:"
df -h

echo "Active Connections:"
ss -s

echo "Apache Status:"
systemctl status apache2 | grep Active
```
**Deploy:**
```bash
sudo cp monitor.sh /usr/local/bin/monitor.sh
sudo chmod +x /usr/local/bin/monitor.sh
sudo /usr/local/bin/monitor.sh
```

---

### 4. Bash Script — Automated Backup (`backup.sh`)
```bash
#!/bin/bash
TIMESTAMP=$(date +%F)
SOURCE="/var/www/html"
DEST="/backup/website-$TIMESTAMP.tar.gz"
tar -czvf $DEST $SOURCE
echo "Backup completed on $TIMESTAMP" >> /backup/backup.log
```
**Deploy:**
```bash
sudo mkdir -p /backup
sudo cp backup.sh /usr/local/bin/backup.sh
sudo chmod +x /usr/local/bin/backup.sh
```

---

### 5. Schedule with Cron Jobs
```bash
sudo crontab -e
```
Add the following lines to run both scripts daily at 6:30 AM:
```
30 6 * * * /usr/local/bin/backup.sh >> /var/log/backup.log 2>&1
30 6 * * * /usr/local/bin/monitor.sh >> /var/log/monitor.log 2>&1
```
Verify:
```bash
sudo crontab -l
```

---

### 6. Monitor Apache Access Logs
```bash
sudo tail /var/log/apache2/access.log
```

---

##  Project Structure

```
linux-aws-deployment/
│
├── scripts/
│   ├── monitor.sh       # System monitoring script
│   └── backup.sh        # Automated backup script
│
├── screenshots/
│   ├── ec2-instance.png
│   ├── apache-status.png
│   ├── monitor-output.png
│   ├── disk-memory-usage.png
│   ├── crontab-setup.png
│   ├── apache-access-log.png
│   └── deployed-webpage.png
│
└── README.md
```

---

##  Screenshots

| Description | Preview |
|-------------|---------|
| EC2 Instance Running | `screenshots/ec2-instance.png` |
| Apache Active Status | `screenshots/apache-status.png` |
| Monitor Script Output | `screenshots/monitor-output.png` |
| Memory & Disk Usage | `screenshots/disk-memory-usage.png` |
| Crontab Scheduled Jobs | `screenshots/crontab-setup.png` |
| Apache Access Logs | `screenshots/apache-access-log.png` |
| Live Deployed Page | `screenshots/deployed-webpage.png` |

---

##  Key Outcomes

- Successfully deployed a live web page accessible via public IP on AWS
- Automated daily system monitoring and backup using Bash + cron
- Gained hands-on experience with Linux administration, Apache, and AWS EC2
- Identified and resolved a log path typo in backup script (`bacup.log` → `backup.log`)

---

## Author

**Kasturi Teja**  
Associate Software Engineer | Cloud Computing Enthusiast  
 Tejakasturi448@gmail.com  
 Railway Kodur, Andhra Pradesh  
 [LinkedIn](https://linkedin.com/in/kasturi-teja-2003th)

---

