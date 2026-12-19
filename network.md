# Project 1: Network Configuration and Troubleshooting

## Set a Static IP Address:
![Static-Ip](./images/static-ip.png)

## Test Network Connectivity:
Use ping to test connectivity to the gateway and an external site (e.g., Google).
ping 192.168.1.1
ping google.com

The image below ping google.com without any loss
![Ping1](./images/ping1.png)

The image below ping 192.168.1.1 unreachable 
![Ping2](./images/ping2.png)

## Capture Network Traffic:
Use tcpdump to capture network traffic on the eth0 interface.
sudo tcpdump -i eth0 -w capture.pcap
Analyze the captured traffic using tcpdump or Wireshark.
tcpdump -r capture.pcap

**While running the code above, i encountered an error telling me tha my 'Your VM's active network interface is enp0s3, not eth0.' after making my research**

Below is the error message encountered and the solution i got, including the captured traffic
![Capture-Network](./images/capture-network.png)

## Set Up a Firewall:
Use ufw (Uncomplicated Firewall) to allow SSH and HTTP traffic.

sudo ufw allow ssh

sudo ufw allow http

sudo ufw enable
![Firewall-Active](./images/firewall-active.png)

## Troubleshoot DNS:
Use dig to troubleshoot DNS resolution.
dig google.com

![Troubleshoot-DNS](./images/dig.png)