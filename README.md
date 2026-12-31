# Born2beroot

**A Debian server installed by hand and locked with a key.**

42 Urduliz · January 2023 · Solo · Debian, LVM, LUKS, UFW, SSH, cron

![The monitoring script telling the state of the server](.github/cover.webp)

## The brief

You get an empty machine and a page of rules. No desktop, no “next, next”: you install a server, divide the disk by hand, encrypt it
and close everything that is not needed. On evaluation day they ask you about every decision.

## How it is built, and what it answers

### 1. Divide the disk

A small partition to boot and the rest encrypted with LUKS. Inside, seven LVM volumes: if the logs fill `/var/log`, the rest of the
system still has room, and they can grow without reinstalling. Whoever takes the disk without the key only takes noise.

```console
$ lsblk -o NAME,SIZE,TYPE,MOUNTPOINTS /dev/vda
NAME                     SIZE TYPE  MOUNTPOINTS
vda                       12G disk
├─vda1                   476M part  /boot
└─vda5                  11.5G part
  └─vda5_crypt          11.5G crypt
    ├─LVMGroup-root      2.8G lvm   /
    ├─LVMGroup-swap      952M lvm   [SWAP]
    ├─LVMGroup-home      1.4G lvm   /home
    ├─LVMGroup-var       1.9G lvm   /var
    ├─LVMGroup-srv       856M lvm   /srv
    ├─LVMGroup-tmp       856M lvm   /tmp
    └─LVMGroup-var--log  2.9G lvm   /var/log
```

### 2. Leave a single door

SSH listens on 4242 instead of 22 and does not let `root` in, not even with the right password. The firewall rejects everything else,
and whoever tries six times in 30 seconds has to wait.

```console
$ sudo ufw status verbose
Status: active
Default: deny (incoming), allow (outgoing), disabled (routed)

To                         Action      From
4242/tcp                   LIMIT IN    Anywhere

$ sudo sshd -T | grep -E '^(port|permitrootlogin)'
port 4242
permitrootlogin no
```

### 3. Demand good passwords

At least ten characters, with an uppercase letter, a lowercase one and a number, without the user's name, and they expire after 30
days. The rule applies to `root` too. Here, four that break a rule each, and one that gets in:

```console
$ try() { echo "emunoz:$1" | sudo chpasswd 2>&1 | grep -m1 BAD || echo accepted; }
$ try Corta1
BAD PASSWORD: The password is shorter than 10 characters
$ try todominusculas99
BAD PASSWORD: The password contains less than 1 uppercase letters
$ try Emunoz-2026-x
BAD PASSWORD: The password contains the user name in some form
$ try Aaaaa-12345x
BAD PASSWORD: The password contains more than 3 same characters consecutively
$ try Bilbao-Sestao-31
accepted
```

### 4. Watch whoever is in charge

`sudo` gives three attempts, requires a real terminal and writes down every command: who, from where and what.

```console
$ sudo tail -2 /var/log/sudo/sudo.log
Dec 30 11:22:45 : emunoz : TTY=pts/0 ; PWD=/home/emunoz ; USER=root ;
    TSID=00000K ; COMMAND=/usr/bin/chage -l emunoz
```

### 5. Let the machine speak

[`monitoring.sh`](monitoring.sh) gathers processor, memory, disk, connections and uses of `sudo`, and `cron` shows it on every screen
every 10 minutes. It is the picture at the top.

> My home server starts from the same ideas: a firewall, a single door and everything kept apart, so that one failure does not drag
> the rest down.

## Try it

In 2023 it was installed by hand, screen by screen. Now the machine installs itself with the same rules, on Windows, macOS with an
Intel processor or Linux:

1. Download the installer of [Debian](https://www.debian.org/download) (*netinst*, amd64).
2. In [VirtualBox](https://www.virtualbox.org/), create a Linux machine with 2 GB of memory and a disk of 12 GB, and start it with that
   installer. Do not let VirtualBox install it on its own: tick *Skip Unattended Installation*.
3. In the menu, choose *Advanced options* → *Automated install*. When it asks for the preconfiguration file, write:

   ```
   https://raw.githubusercontent.com/enekomb/born2beroot/main/preseed.cfg
   ```

4. It only asks for the passwords and for the key of the disk. When it ends, unlock the disk with that key and log in as `emunoz`.

The machine is erased and installed from scratch, so do this in a virtual one, never on your computer.

Do you already have a Debian? `sudo bash configure.sh <user>` applies everything but the disk. It moves SSH to port 4242.

## The code

```
preseed.cfg     Answers for the installer: the disk, the packages and the user
configure.sh    Groups, SSH, firewall, passwords, sudo and cron
config/         The settings that configure.sh puts in place
monitoring.sh   The state of the server, in every open terminal
concepts.md     What each piece is and why it is there
```

---

After handing it in I have gone over it with the help of AI (Claude Code). If you are at 42, read it to
understand it, but write your own: that is what the project is for.

[MIT](LICENSE) · Eneko Muñoz Bordona
