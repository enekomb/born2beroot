# Concepts

What had to be understood to set up the server, in a few lines each.

## The virtual machine

**VirtualBox** runs one computer inside another. The disk of the guest is a file of the host, and an ISO image
works as if it were an installation disc.

**Debian or CentOS.** Debian is kept by a community, has a huge number of packages and is easy to set up, so it is a
good first server. CentOS followed Red Hat Enterprise Linux, and was aimed at companies that wanted the same
system without paying for the support.

**GRUB** is the first program that starts. It loads the kernel of Linux, and its menu allows choosing another one if
the last update does not work.

## The disk

**Partitions** divide a disk so that one part cannot harm the others: if the logs fill `/var/log`, the system still
has room to work.

| Folder | What it keeps |
|---|---|
| `/` | The root of the tree: everything hangs from it |
| `/bin`, `/sbin` | Essential programs, for everyone and for the administrator |
| `/boot` | What is needed to start: the kernel and GRUB |
| `/dev` | The devices, seen as files |
| `/etc` | The settings of the system |
| `/home` | A folder for each user |
| `/lib`, `/lib64` | Libraries and modules of the kernel |
| `/media`, `/mnt` | Where USB drives and other disks appear |
| `/opt` | Big programs that are not from the distribution |
| `/proc`, `/sys` | Information from the kernel; it is not on the disk |
| `/root` | The home folder of the administrator |
| `/srv` | The data that the server offers |
| `/tmp` | Temporary files |
| `/usr` | Installed programs and what they share |
| `/var` | What keeps changing: logs, databases, queues |
| swap | It is not a folder: it is room to move memory to when it runs out |

**LVM** (Logical Volume Manager) puts a layer between the disks and the partitions. The disks form a group, and the
volumes taken from it can grow or shrink later without installing again.

**ext4** is the usual file system of Linux. It keeps a journal of the changes, so a power cut does not break it.

**Encryption.** Whoever takes the disk without the passphrase only takes noise. The price is that the passphrase is
needed at every start, and that if it is lost the data is lost with it.

## Who can do what

**su** opens a session as another user, with *their* password. **sudo** runs a single command as another user, with
*your own* password, and only if `/etc/sudoers` allows it. It also writes down who did what.

**AppArmor** limits each program with a profile. Even if someone takes control of a program, the kernel does not let
it touch what is not in its profile.

**Password policy.** `/etc/login.defs` sets how long a password lasts, and `pwquality` what it has to be like.

## From outside

**SSH** opens a terminal on another computer. Everything travels encrypted, so nobody on the way can read it.

**UFW** (Uncomplicated Firewall) writes the rules of the kernel's firewall with commands that are easy to read:
everything closed, except the ports that are needed.

**Fail2ban** reads the logs and blocks for a while the addresses that keep failing the password.

**cron** runs commands at certain times. Each line of the crontab says when and what.

## The website

**HTTP** is a conversation: the browser asks for something and the server answers. A single page needs many of these
requests: the text, the styles, the pictures...

**lighttpd** is a web server that uses little memory and processor.

**PHP** runs on the server and writes the page before sending it. WordPress is made with it.

**FastCGI** connects them. Instead of starting PHP for each visit, a few processes stay ready and the web server hands
them the requests.

**MariaDB** is the database, where WordPress keeps the posts and the users. It was born from MySQL and works in the
same way.

**wget** downloads files from the terminal. It is how WordPress gets to the server.
