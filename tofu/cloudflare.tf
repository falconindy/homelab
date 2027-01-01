# The public DNS names. To publish one, add it here and give it a route on the public edge
# (k8s/platform/ingress-public).
module "cloudflare_dns" {
  source = "./modules/cloudflare/dns"

  zone_id      = local.cloudflare_zone_id
  zone         = "falconindy.com"
  cname_target = "scoot.falconindy.com"
  public_names = toset(["homeassistant", "id", "immich"])
}
