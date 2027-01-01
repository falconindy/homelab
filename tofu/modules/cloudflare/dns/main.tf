# The public names: one unproxied CNAME each, all to the home address. Only the records declared
# here are touched. The target's own record is cloudflare-ddns's (k8s/apps/cloudflare-ddns), and
# the _acme-challenge records are cert-manager's.
resource "cloudflare_dns_record" "public" {
  for_each = var.public_names

  zone_id = var.zone_id
  name    = "${each.key}.${var.zone}"
  type    = "CNAME"
  content = var.cname_target
  ttl     = 1 # automatic
  proxied = false
}
