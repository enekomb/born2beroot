#!/bin/bash
# Shows the state of the server in every open terminal. cron runs it every 10 minutes:
#   */10 * * * * bash /root/monitoring.sh

SUDO_LOG=/var/log/sudo/sudo.log

count_physical_processors() {
    grep "physical id" /proc/cpuinfo | sort -u | wc -l
}

# The time spent on programs plus the time spent on the kernel.
measure_processor_usage() {
    LC_ALL=C top -bn1 | tr ',' ' ' | awk '/^%Cpu/ {
        for (field = 2; field <= NF; field++)
            if ($field == "us" || $field == "sy")
                usage += $(field - 1)
        printf("%.0f%%", usage)
    }'
}

describe_memory() {
    local used total percentage
    read -r used total < <(LC_ALL=C free -h | awk '/^Mem:/ {print $3, $2}')
    percentage=$(LC_ALL=C free -k | awk '/^Mem:/ {printf("%.2f%%", $3 / $2 * 100)}')
    echo "$used/$total ($percentage)"
}

describe_disks() {
    df -h --total | awk '/^total/ {print $3 "/" $2 " (" $5 ")"}'
}

uses_logical_volumes() {
    if lsblk --output TYPE | grep -q lvm; then
        echo yes
    else
        echo no
    fi
}

count_tcp_connections() {
    awk '/^TCP:/ {print $3}' /proc/net/sockstat
}

describe_network() {
    local ip_address mac_address
    ip_address=$(hostname -I | awk '{print $1}')
    mac_address=$(ip link show | awk '/link\/ether/ {print $2; exit}')
    echo "IP $ip_address ($mac_address)"
}

wall "
	Architecture	: $(uname -srm)
	CPU Physical	: $(count_physical_processors)
	Virtual CPU	: $(nproc)
	CPU Usage	: $(measure_processor_usage)
	Memory Usage	: $(describe_memory)
	Disk Usage	: $(describe_disks)
	Last Boot	: $(who -b | awk '{print $3, $4}')
	LVM Use		: $(uses_logical_volumes)
	TCP Connections	: $(count_tcp_connections) Established
	User Log	: $(who | wc -l)
	Network		: $(describe_network)
	Sudo		: $(grep -c USER "$SUDO_LOG")
"
