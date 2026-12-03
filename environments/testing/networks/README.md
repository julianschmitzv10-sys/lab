# Networks - testing
This Terraform / Opentofu root is used to setup the network infrastructure for this environment.

The main functionallity is to setup an interface on the OPNsense firewall connected to a VLAN device.
It furthermore sets up the DHCP range and basic firewall rules.

A virtual IP (VIP) is set to function as a kubernetes controlplane entrypoint later on.

MANUAL INTERVENTION:
Since the switching hardware isn't manageable through terraform, the port tagging needs to be set up manually.
