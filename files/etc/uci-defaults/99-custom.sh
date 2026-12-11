#!/bin/sh
# 5.5 专用：保持默认 WAN 入站 REJECT（不放宽），单网卡静态 IP
uci set network.lan.ipaddr='192.168.5.5'
uci set network.lan.netmask='255.255.255.0'
uci set network.lan.gateway='192.168.5.1'
uci set network.lan.dns='192.168.5.1'
uci set dhcp.lan.ignore='1'
uci set dhcp.lan.dynamicdhcp='0'
uci set dhcp.lan.dhcpv4='disabled'
uci set uhttpd.main.listen_http='192.168.5.5:80'
uci add_list uhttpd.main.listen_http='100.99.51.28:80'
uci set uhttpd.main.listen_https='192.168.5.5:443'
uci add_list uhttpd.main.listen_https='100.99.51.28:443'
uci set system.@system[0].timezone='CST-8'
uci set system.@system[0].zonename='Asia/Shanghai'
uci commit network
uci commit dhcp
uci commit uhttpd
uci commit system
exit 0
