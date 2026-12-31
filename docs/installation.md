# Installation, step by step

Each step has its folder of screenshots, numbered in order. The system is in Spanish.

## The virtual machine

| Step | What is done |
|---|---|
| [Campus storage](../screenshots/01-campus-storage) | A folder for the machine on the shared disk of the school |
| [Free disk space](../screenshots/02-free-disk-space) | Cleaning the computer to make room for it |
| [Debian image](../screenshots/03-debian-image) | Downloading the installer |
| [Virtual machine](../screenshots/04-virtual-machine) | Memory and disk in VirtualBox |

## Installing Debian

| Step | What is done |
|---|---|
| [Installer basics](../screenshots/05-installer-basics) | Language, name of the machine, users and passwords |
| [Partitions](../screenshots/06-partitions) | One to start (`/boot`) and one for everything else |
| [Disk encryption](../screenshots/07-disk-encryption) | A passphrase for the second one |
| [Logical volumes](../screenshots/08-logical-volumes) | Inside it: root, home, var, srv, tmp, var-log and swap |
| [Packages and GRUB](../screenshots/09-packages-and-grub) | Only the basics, without a desktop |

## Securing it

| Step | What is done |
|---|---|
| [First login](../screenshots/10-first-login) | Unlocking the disk and logging in |
| [Users and groups](../screenshots/11-users-and-groups) | `sudo` and `user42` |
| [Rules of sudo](../screenshots/12-sudo-rules) | Three tries, a log of everything, only from a terminal |
| [SSH server](../screenshots/13-ssh-server) | Another port (4242) and no root |
| [Firewall](../screenshots/14-firewall) | UFW: only the port of SSH |
| [SSH connection](../screenshots/15-ssh-connection) | Forwarding the port and connecting from outside |
| [Password policy](../screenshots/16-password-policy) | How long they last and what they have to be like |
| [Monitoring](../screenshots/17-monitoring) | `monitoring.sh` every 10 minutes with cron |

## Extra: a website

| Step | What is done |
|---|---|
| [lighttpd](../screenshots/18-lighttpd) | The web server |
| [WordPress](../screenshots/19-wordpress) | Downloading and setting it up |
| [MariaDB](../screenshots/20-mariadb) | Its database |
| [PHP](../screenshots/21-php) | The language it is written in |
| [FastCGI](../screenshots/22-fastcgi) | Connecting PHP and lighttpd |
| [Fail2ban](../screenshots/23-fail2ban) | Blocking whoever keeps failing the password |
