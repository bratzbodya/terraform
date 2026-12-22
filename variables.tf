variable "proxmox_endpoint" {
  description = "Proxmox API endpoint"
  type        = string
  default     = "https://192.168.2.2:8006/"
}
variable "proxmox_api_token" {
  description = "Proxmox API token in format user@realm!tokenid=secret"
  type        = string
  sensitive   = true
}
variable "ssh_public_key" {
  description = "Path to SSH public key for VM user"
  type        = string
  default     = "~/.ssh/id_ed25519.pub"
}
