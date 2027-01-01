variable "zone_id" {
  description = "ID of the zone the records live in."
  type        = string
}

variable "zone" {
  description = "Name of that zone."
  type        = string
}

variable "cname_target" {
  description = "Where every public name points."
  type        = string
}

variable "public_names" {
  description = "Names under the zone, each a CNAME to cname_target."
  type        = set(string)
}
