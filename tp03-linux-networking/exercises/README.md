# TP03 – Linux Networking

## Overview

This practical lab focuses on Linux network administration, IP configuration, routing, connectivity testing, DNS resolution, and network diagnostics.

The exercises were implemented and executed on Ubuntu Server 24.04.5 LTS running in Oracle VirtualBox with NAT networking.

## Lab Environment

- Operating System: Ubuntu Server 24.04.5 LTS
- Virtualization: Oracle VirtualBox
- VM Name: SVR-L01
- Network Mode: NAT
- Network Interface: enp0s3
- IPv4 Address: 10.0.2.15/24
- Default Gateway: 10.0.2.2
- DNS Server: 192.168.2.1
- Shell: GNU Bash

## Exercise 01 – Network Interfaces

**Script:** `01_network_interfaces.sh`

### Objective

Identify network interfaces and inspect their operational state, IP addresses, and interface properties.

### Commands Practiced

- `ip -br link` – Displays network interfaces and their states.
- `ip -br addr` – Displays interfaces and assigned IP addresses.
- `ip link show` – Displays detailed interface information.

### Observed Results

- Loopback interface: `lo`
- Network interface: `enp0s3`
- Interface state: `UP`
- IPv4 address: `10.0.2.15/24`
- MAC address: `08:00:27:d2:d2:ad`
- MTU: `1500`

## Exercise 02 – IP Configuration and Routing

**Script:** `02_ip_configuration.sh`

### Objective

Inspect IPv4 configuration, routing tables, and the default gateway.

### Commands Practiced

- `ip -4 addr show` – Displays IPv4 configuration.
- `ip route` – Displays the routing table.
- `ip route show default` – Displays the default route.
- `ip addr show enp0s3` – Displays interface configuration.

### Observed Results

- IPv4 address: `10.0.2.15/24`
- Default gateway: `10.0.2.2`
- Local network: `10.0.2.0/24`
- Interface: `enp0s3`
- Network configuration: DHCP

## Exercise 03 – Network Connectivity Check

**Script:** `03_connectivity_check.sh`

### Objective

Test connectivity to the VirtualBox gateway, an external IP address, and an HTTPS destination.

### Commands Practiced

- `ping -c 2` – Sends two ICMP echo requests.
- `curl -fsSI` – Tests an HTTPS endpoint using an HTTP HEAD request.
- `--max-time` – Limits the maximum request duration.

### Practical Tests

1. VirtualBox gateway: `10.0.2.2`
2. Public IP address: `1.1.1.1`
3. HTTPS destination: `https://ubuntu.com`

### Observed Results

All three connectivity checks completed successfully.

**Learning outcome:** Practiced basic network reachability testing and HTTPS connectivity verification.

## Exercise 04 – DNS Resolution

**Script:** `04_dns_resolution.sh`

### Objective

Inspect DNS configuration and resolve domain names into IPv4 and IPv6 addresses.

### Commands Practiced

- `resolvectl status` – Displays DNS configuration.
- `cat /etc/resolv.conf` – Displays resolver configuration.
- `getent ahostsv4` – Resolves IPv4 addresses.
- `getent ahostsv6` – Resolves IPv6 addresses.

### Observed Results

- Local DNS stub resolver: `127.0.0.53`
- Configured IPv4 DNS server: `192.168.2.1`
- Configured IPv6 DNS server: `fd17:625c:f037:2::3`
- Search domain: `speedport.ip`
- Successful IPv4 and IPv6 resolution for `ubuntu.com`.

## Exercise 05 – Network Diagnostics

**Script:** `05_network_diagnostics.sh`

### Objective

Collect essential network information and inspect listening sockets, SSH service status, and kernel messages.

### Commands Practiced

- `ip -br addr` – Displays network interfaces and IP addresses.
- `ip route` – Displays routing information.
- `ss -tuln` – Lists listening TCP and UDP sockets.
- `systemctl is-active ssh` – Checks SSH service status.
- `journalctl -k -n 10 --no-pager` – Displays recent kernel messages.

### Observed Results

- Network interface `enp0s3`: UP
- Default gateway: `10.0.2.2`
- SSH service: active
- SSH listening on TCP port `22`
- DNS-related sockets visible on port `53`
- DHCP client socket visible on UDP port `68`

Some kernel messages related to the virtual graphics driver were observed. They were not identified as network failures.

## Final Validation

All five Bash scripts passed syntax validation using `bash -n`.

| Exercise | Script | Validation |
|---|---|---|
| 01 | `01_network_interfaces.sh` | Passed |
| 02 | `02_ip_configuration.sh` | Passed |
| 03 | `03_connectivity_check.sh` | Passed |
| 04 | `04_dns_resolution.sh` | Passed |
| 05 | `05_network_diagnostics.sh` | Passed |

All five scripts were executed in the Ubuntu Server environment.

## Skills Acquired

- Linux network interface inspection.
- IPv4 and IPv6 configuration analysis.
- Routing table and default gateway inspection.
- Network connectivity testing.
- DNS configuration and name resolution.
- TCP and UDP socket inspection.
- SSH service monitoring.
- Kernel log inspection.
- Bash scripting and syntax validation.

## Repository Structure

```text
tp03-linux-networking/
├── exercises/
│   ├── README.md
│   ├── 01_network_interfaces.sh
│   ├── 02_ip_configuration.sh
│   ├── 03_connectivity_check.sh
│   ├── 04_dns_resolution.sh
│   └── 05_network_diagnostics.sh
```

## Conclusion

This lab provided practical experience with Linux networking and basic network troubleshooting.

The five exercises demonstrate the ability to inspect network interfaces, understand IP routing, test connectivity, resolve DNS names, and collect diagnostic information using Linux command-line tools.
