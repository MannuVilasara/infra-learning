terraform {
  required_providers {
    digitalocean = {
      source = "digitalocean/digitalocean"
      version = "~> 2.0"
    }
  }
}

variable "do_token" {
  type = string
}

provider "digitalocean" {
  token = var.do_token
}

resource "digitalocean_droplet" "server" {
  image  = "ubuntu-22-04-x64"
  name   = "terraform-server"
  region = "blr1"
  size   = "s-1vcpu-512mb-10gb"

  ssh_keys = [
    "10:03:7f:b5:c2:03:7e:85:af:ec:ca:d7:85:13:e5:a3"
  ]
}

output "server_ip" {
  value = digitalocean_droplet.server.ipv4_address
}