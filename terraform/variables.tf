variable "timezone" {
  type    = string
  default = "UTC"
}

variable "pihole_image" {
  type        = string
  description = "Required immutable Pi-hole image reference, e.g. pihole/pihole@sha256:<verified digest>. No mutable tag default."
  validation {
    condition     = can(regex("^pihole/pihole@sha256:[0-9a-f]{64}$", var.pihole_image))
    error_message = "Supply an immutable pihole/pihole@sha256: digest verified for the host architecture."
  }
}

variable "pihole_password" {
  type        = string
  sensitive   = true
  description = "Supply via TF_VAR_pihole_password; Terraform state may contain this secret."
}
