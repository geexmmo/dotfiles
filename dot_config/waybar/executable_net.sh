#!/bin/sh
# Compact network indicator: icon + last two octets of primary IPv4
iface=$(ip -4 route show default 2>/dev/null | awk '{for (i=1;i<=NF;i++) if ($i=="dev") {print $(i+1); exit}}')
if [ -n "$iface" ]; then
    ip_addr=$(ip -4 -o addr show dev "$iface" scope global 2>/dev/null | awk '{print $4}' | cut -d/ -f1 | head -n1)
fi
if [ -z "$ip_addr" ]; then
    printf '{"text":"\uf072","tooltip":"Disconnected","class":"disconnected"}\n'
    exit 0
fi
short=$(printf '%s' "$ip_addr" | awk -F. '{if (NF==4) print $(NF-1)"."$NF; else print $0}')
if [ -e "/sys/class/net/$iface/wireless" ]; then
    icon='\uf1eb'
else
    icon='\uf796'
fi
printf '{"text":"%s %s","tooltip":"%s (%s)","class":""}\n' "$icon" "$short" "$ip_addr" "$iface"
