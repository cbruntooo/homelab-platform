variable "timezone" {
  type = string
  default = "Europe/London"
}
variable "pihole_image" {
  type = string
  description = "Pin to a verified Pi-hole version or digest before applying."
  default = "pihole/pihole:2025.08.0"
}
variable "pihole_password" {
  type = string
  sensitive = true
  description = "Supply via TF_VAR_pihole_password; sensitive data may persist in Terraform state."
}
