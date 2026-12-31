#!/bin/bash
# Applies the rules of the project to a new Debian: sudo bash configure.sh <user>
set -euo pipefail

SSH_PORT=4242
PACKAGES=(openssh-server ufw sudo cron libpam-pwquality iptables iproute2)
PASSWORD_RULES="retry=3 minlen=10 ucredit=-1 lcredit=-1 dcredit=-1 maxrepeat=3 reject_username difok=7 enforce_for_root"

user=${1:?Usage: sudo bash configure.sh <user>}
cd "$(dirname "$0")"

install_packages() {
    if ! dpkg --status "${PACKAGES[@]}" > /dev/null 2>&1; then
        apt-get update
        DEBIAN_FRONTEND=noninteractive apt-get install --yes --no-install-recommends "${PACKAGES[@]}"
    fi
}

name_the_machine() {
    echo "${user}42" > /etc/hostname
    sed -i "s/^127\.0\.1\.1.*/127.0.1.1\t${user}42/" /etc/hosts
}

create_groups() {
    groupadd --force user42
    usermod --append --groups sudo,user42 "$user"
}

# While Debian is being installed there is no firewall running, and ufw refuses to write its rules.
# With the old version of iptables it only gives a warning.
write_firewall_rules() {
    local tool
    if ! iptables -V > /dev/null 2>&1; then
        for tool in iptables ip6tables; do update-alternatives --set "$tool" "/usr/sbin/$tool-legacy"; done
    fi
    ufw default deny incoming
    ufw limit "$SSH_PORT/tcp" # Six attempts in 30 seconds, and that address has to wait.
    for tool in iptables ip6tables; do update-alternatives --auto "$tool"; done
}

leave_a_single_door() {
    install -D --mode=644 config/sshd.conf /etc/ssh/sshd_config.d/42.conf
    systemctl disable ssh.socket 2> /dev/null || true
    systemctl enable ssh
    write_firewall_rules
    sed -i 's/^ENABLED=.*/ENABLED=yes/' /etc/ufw/ufw.conf
    systemctl enable ufw
}

demand_good_passwords() {
    sed -i "s/pam_pwquality.so.*/pam_pwquality.so $PASSWORD_RULES/" /etc/pam.d/common-password
    if ! grep -q "pam_pwquality.so $PASSWORD_RULES" /etc/pam.d/common-password; then
        echo "The rules for the passwords could not be written." >&2
        exit 1
    fi
    sed -i 's/^PASS_MAX_DAYS.*/PASS_MAX_DAYS 30/
            s/^PASS_MIN_DAYS.*/PASS_MIN_DAYS 2/
            s/^PASS_WARN_AGE.*/PASS_WARN_AGE 7/' /etc/login.defs
    for account in root "$user"; do
        chage --maxdays 30 --mindays 2 --warndays 7 "$account"
    done
}

watch_the_administrator() {
    mkdir -p /var/log/sudo
    visudo --check --quiet --file=config/sudoers
    install --mode=440 config/sudoers /etc/sudoers.d/42
}

let_the_machine_speak() {
    install --mode=755 monitoring.sh /usr/local/bin/monitoring.sh
    install --mode=644 config/monitoring.cron /etc/cron.d/monitoring
}

install_packages
name_the_machine
create_groups
leave_a_single_door
demand_good_passwords
watch_the_administrator
let_the_machine_speak
echo "Done. Restart the machine, and from then on: ssh $user@<address> -p $SSH_PORT"
