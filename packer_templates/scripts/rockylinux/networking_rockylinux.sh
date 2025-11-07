#!/bin/sh -eux

#TODO: get version of rocky

major_version=10
#TODO: see if we can do grubby --update-kernel=ALL?

# Disable Predictable Network Interface names and use eth0
grubby --args="net.ifnames=0 biosdevname=0" --update-kernel=$(grubby --default-kernel)

# Cleanup the old network names and generate a new one
rm -v /etc/NetworkManager/system-connections/*.nmconnection

ID=$(uuidgen)
cat <<EOF >/etc/NetworkManager/system-connections/eth0.nmconnection
[connection]
id=eth0
uuid=$ID
type=ethernet
interface-name=eth0

[ethernet]
method=auto

[ipv6]
addr-gen-mode=default
method=auto

[proxy]
EOF

chmod 600 /etc/NetworkManager/system-connections/eth0.nmconnection
