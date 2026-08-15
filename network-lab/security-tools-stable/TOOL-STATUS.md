# Tool Status

Available in the private `analyzer` container: Nmap, TShark, tcpdump, mitmproxy, Bettercap, Suricata, dig, curl, ip, ss, mtr, traceroute, and iPerf3.

Zeek runs in its own private container from the official Zeek LTS image.

Ettercap is not available in the current Kali rolling repository as an executable package; `ettercap-common` supplies support files only. It is intentionally not replaced with a third-party binary.

Live evil-twin/rogue-access-point tooling is not included. It requires monitor-mode Wi-Fi hardware and can disrupt or impersonate real wireless networks. Keep wireless practice to packet analysis and defensive detection in an authorized isolated environment.
