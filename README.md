# born2beroot — Linux Server Setup

> 42 Urduliz — Common Core project

A system administration project: configure a secure Debian virtual machine from scratch following strict security policies.

---

## What Was Configured

- **OS**: Debian (latest stable)
- **Partitioning**: LVM with encrypted partitions
- **SSH**: Custom port, root login disabled
- **Firewall**: UFW — only necessary ports open
- **sudo**: Custom group, limited TTY, full command logging
- **Password policy**: expiry, complexity, retries
- **Monitoring script**: broadcasts system info every 10 min via cron

## Monitoring Script

`monitoring.sh` displays at login:
- Architecture & kernel version
- CPU physical/virtual count
- RAM & disk usage
- CPU load, last boot, LVM status
- Active connections, logged-in users
- Network (IP + MAC)
- sudo command count

## Skills

`Linux` `Debian` `System Administration` `Security` `LVM` `SSH` `UFW` `cron` `bash`
