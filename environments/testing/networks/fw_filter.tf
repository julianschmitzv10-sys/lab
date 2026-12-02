resource "opnsense_firewall_filter" "allow_dns" {
  interface = {
    interface = [resource.opnsense_interfaces_assignment.cluster.id]
  }
  description = "${var.tf_dscr_prefix} Allow DNS"
  sequence    = 10
  filter = {
    action    = "pass"
    direction = "in"
    protocol  = "TCP/UDP"

    source = {
      net = resource.opnsense_interfaces_assignment.cluster.id
    }

    destination = {
      net  = "${resource.opnsense_interfaces_assignment.cluster.id}ip"
      port = 53
    }
  }
}

resource "opnsense_firewall_filter" "block_prv" {
  interface = {
    interface = [resource.opnsense_interfaces_assignment.cluster.id]
  }
  description = "${var.tf_dscr_prefix} Block all to private networks"
  sequence    = 100
  filter = {
    action    = "pass"
    direction = "in"
    protocol  = "any"

    source = {
      # net = "opt11"
      net = resource.opnsense_interfaces_assignment.cluster.id
    }

    destination = {
      invert = true
      net    = opnsense_firewall_alias.cluster-prv-addresses.name
    }
  }
}

