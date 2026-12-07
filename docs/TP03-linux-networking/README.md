
# TP03 – Linux Networking

## 1. Overview

This practical lab focuses on Linux network administration and troubleshooting using Ubuntu Server 24.04.5 LTS running in Oracle VirtualBox.

The objective is to understand network interfaces, IP addressing, routing, DNS resolution, Netplan configuration and connectivity testing.

## 2. Lab Environment

| Component | Configuration |
|---|---|
| Operating System | Ubuntu Server 24.04.5 LTS |
| Host Operating System | Windows 11 |
| Virtualization | Oracle VirtualBox |
| Network Adapter | NAT |
| Network Interface | enp0s3 |
| Ubuntu IPv4 Address | 10.0.2.15/24 |
| Default Gateway | 10.0.2.2 |
| DNS Server | 192.168.2.1 |
| Local DNS Resolver | 127.0.0.53 |
| Network Manager | Netplan / systemd-networkd |

## 3. Topics Covered

- Network interfaces and IP addressing
- IPv4 and IPv6 fundamentals
- CIDR notation and subnet masks
- DHCP and static IP configuration
- Default gateway and routing tables
- DNS resolution and systemd-resolved
- Netplan configuration and validation
- VirtualBox NAT networking
- Network connectivity troubleshooting
- HTTP and HTTPS connectivity testing

## 4. Important Linux Commands

### Network Interfaces

```bash
ip -br addr
ip -4 addr show enp0s3
```

### Routing

```bash
ip route
```

### Connectivity Testing

```bash
ping -c 4 1.1.1.1
ping -c 4 ubuntu.com
```

### DNS Troubleshooting

```bash
getent ahostsv4 ubuntu.com
getent ahostsv6 ubuntu.com
resolvectl status
resolvectl query ubuntu.com
cat /etc/resolv.conf
```

### HTTPS Connectivity

```bash
curl -I --max-time 10 https://ubuntu.com
```

### Netplan and Network Management

```bash
sudo netplan get
sudo netplan generate --debug
sudo netplan status
networkctl status enp0s3
```

## 5. Practical Network Configuration

The active Netplan configuration uses DHCP:

```yaml
network:
  version: 2
  ethernets:
    enp0s3:
      dhcp4: true
```

A separate static configuration was prepared and validated in an isolated temporary directory using:

```bash
sudo netplan generate --root-dir /tmp/netplan-validation --debug
```

The generated configuration was inspected without applying it to the active network interface.

**Important:** The active Ubuntu network configuration remained unchanged. DHCP was preserved to avoid interrupting the SSH connection.

## 6. Practical Test Results

| Test | Result |
|---|---|
| Network interface | UP |
| IPv4 configuration | 10.0.2.15/24 |
| Default gateway | 10.0.2.2 |
| Ping to 1.1.1.1 | 4 packets received, 0% loss |
| DNS resolution | Successful |
| Ping to ubuntu.com | No ICMP responses received |
| HTTPS request to ubuntu.com | HTTP/2 200 observed |
| DNS configuration | Verified with resolvectl |

### Important Troubleshooting Observation

The hostname `ubuntu.com` was successfully resolved to an IP address, even though the ping test received no ICMP responses.

The HTTPS request using curl succeeded.

This demonstrates that DNS resolution, ICMP connectivity and HTTPS connectivity are separate network checks.

A failed ping does not necessarily mean that Internet access is unavailable.

## 7. Key Learnings

After completing this lab, I can:

- Identify and inspect Linux network interfaces.
- Interpret IPv4 and IPv6 addresses.
- Understand subnet masks and CIDR notation.
- Analyze routing tables and default gateways.
- Distinguish DHCP from static IP configuration.
- Diagnose DNS resolution problems.
- Understand the role of systemd-resolved.
- Validate Netplan configurations safely.
- Test network connectivity using ping and curl.
- Perform a structured Linux network troubleshooting procedure.

## 8. Learning Resources

Detailed course documentation and practical explanations:

[TP3 – Linux Networking Complete Course (PDF)](TP3_Linux_Networking_Cours_Complet_Theorie_Pratiques.pdf)

---

**Project:** Linux & DevOps Training  
**Lab:** TP03 – Linux Networking  
**Environment:** Ubuntu Server 24.04.5 LTS / VirtualBox  
**Status:** Completed
