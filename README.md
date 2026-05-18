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

---

## Academic Integrity

This repository is shared for **educational and portfolio purposes only**.

**For 42 students:**
- Do not copy this code for your own project submissions
- Use it as a reference to understand concepts and approaches
- Write your own original solution — that is the only way to actually learn

*42's core values are learning through practice, peer collaboration, and genuine problem-solving.*

---

## License

MIT — see [LICENSE](LICENSE) for details.
Copyright (c) 2026 Eneko Muñoz Bordona