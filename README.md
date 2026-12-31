# Born2beroot

**A Debian server installed by hand and locked with a key.**

42 Urduliz · January 2023 · Solo · Debian, LVM, LUKS, UFW, SSH, cron

![The monitoring script telling the state of the server](.github/cover.webp)

## The brief

You get an empty machine and a page of rules. No desktop, no “next, next”: you install a server, divide the disk by hand, encrypt it
and close everything that is not needed. On evaluation day they ask you about every decision.

## How it is built, step by step

1. **Divide the disk.** A small partition to boot and the rest encrypted with LUKS. Inside, seven LVM volumes: system, users, logs,
   temporary files… If one fills up it does not drag the others down, and they can grow without reinstalling.
2. **Leave a single door.** SSH listens on 4242 instead of 22 and does not let `root` in. The firewall rejects everything else.
3. **Demand good passwords.** At least ten characters, with an uppercase letter, a lowercase one and a number, without the user's
   name, and they expire after 30 days. The rule applies to `root` too.
4. **Watch whoever is in charge.** `sudo` gives three attempts, requires a real terminal and writes down every command.
5. **Let the machine speak.** `monitoring.sh` gathers processor, memory, disk, connections and uses of `sudo`, and `cron` shows it on
   every screen every 10 minutes.

As an extra, a website with lighttpd, PHP, MariaDB and WordPress, and Fail2ban to block whoever keeps failing the password.

> My home server starts from the same ideas: a firewall, a single door and everything kept apart, so that one failure does not drag
> the rest down.

## Try it

This project is a whole machine, with its encrypted disk, so there is nothing to compile. You can build the same one in
[VirtualBox](https://www.virtualbox.org/), on Windows, macOS or Linux, following the guide:

- [Installation, step by step](docs/installation.md), with 184 screenshots
- [What each piece is and why it is there](docs/concepts.md)

## What is here

```
monitoring.sh          The state of the server, in every open terminal
docs/installation.md   The guide
docs/concepts.md       The answers for evaluation day
screenshots/           One folder for each step
```

---

After handing it in I have gone over it with the help of AI (Claude Code). If you are at 42, read it to understand it, but write your own: that is what the project is for.

[MIT](LICENSE) · Eneko Muñoz Bordona
