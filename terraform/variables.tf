variable "timezone" {
  type    = string
  default = "UTC"
}

variable "pihole_image" {
  type        = string
  description = "Verify and pin a tested release before applying."
  default     = "pihole/pihole:2025.08.0"
}

variable "pihole_password" {
  type        = string
  sensitive   = true
  description = "Supply via TF_VAR_pihole_password; Terraform state may contain this secret."
}
