variable "region" {
  default = "us-west-1"
}

variable "ami_id" {
  default = "ami-04fdea8e25817cdca"
}

variable "cloudflare_token" {
  type      = string
  sensitive = true
}

variable "cloudflare_zone_id" {
  type = string
}

variable "my_ip" {
  default = "0.0.0.0/0"
}

variable "domain_name" {
  default = "shallom.tech"
}

variable "cloudflare_account_id" {
  type = string
}