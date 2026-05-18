#!/bin/bash
#Arquitecture
arch=$(uname -srvmo)
#CPU Physical
CPUp=$(lscpu | awk 'NR==5 {print $2}')
#Virtual CPU
CPUv=$(lscpu | grep Socket\(s\) | awk '{print $2}')
#CPU Usage
CPUu=$(top -bn1 | grep '^%Cpu' | cut -c 9- | xargs | awk '{printf("%1.f%%"), $2 + $4}')
#Memory Usage
MemT=$(free -h | grep Mem | awk '{print $2}')
MemU=$(free -h | grep Mem | awk '{print $3}')
Memp=$(free -k | grep Mem | awk '{printf("%.2f%%"), $3 / $2 * 100}')
#Disk Usage
DiskT=$(df -h --total | grep total | awk '{print $2}')
DiskU=$(df -h --total | grep total | awk '{print $3}')
DiskP=$(df -h --total | grep total | awk '{print $5}')
#Last Boot
Boot=$(who -b  | awk '{print($3 " "$4)}')
#LVM
isLVM=$(if [ $(lsblk | grep lvm | wc -l) -eq 0 ]; then echo no; else echo yes; fi)
#TCP Conenctions
TCP=$(grep TCP /proc/net/sockstat | awk '{print $3}')
#User Log
User=$(who | wc -l)
#Network IP
IP=$(hostname -I | awk '{print $1}')
MAC=$(ip link show | grep link/ether | awk '{print $2}')
#Sudo
Sudo=$(cat  /var/log/sudo/sudo.log | grep USER | wc | awk '{printf "%s\n", $1}')

wall "	
	Arquitecture	: $arch
	CPU Physical	: $CPUp
	Virtual CPU	: $CPUv
	CPU Usage	: $CPUu
	Memory Usage	: $MemU/${MemT} ($Memp)
	Disk Usage	: $DiskU/${DiskT} ($DiskP)
	Last Boot	: $Boot
	LVM Use		: $isLVM
	TCP Conenctions	: $TCP Established
	User Log	: $User
	Network		: IP $IP ($MAC)
	Sudo		: $Sudo

	"
