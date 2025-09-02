variable "name" {
  type        = string
}

variable "zone" {
  type        = string
}

variable "machine_type" {
  type        = string
  default     = "e2-standard-2"
}

variable "image" {
  type        = string
  default     = "debian-cloud/debian-12"
}

variable "subnetwork" {
  type        = string
}
