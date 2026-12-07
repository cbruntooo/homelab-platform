resource "docker_image" "pihole" {
  name         = var.pihole_image
  keep_locally = true
}

resource "docker_volume" "pihole" {
  name = "pihole-etc"
}

resource "docker_container" "pihole" {
  name    = "pihole"
  image   = docker_image.pihole.image_id
  restart = "unless-stopped"

  healthcheck {
    test         = ["CMD-SHELL", "pihole status | grep -q 'DNS service is running'"]
    interval     = "30s"
    timeout      = "10s"
    retries      = 3
    start_period = "60s"
  }

  env = [
    "TZ=${var.timezone}",
    "FTLCONF_webserver_api_password=${var.pihole_password}",
    "FTLCONF_dns_listeningMode=ALL",
  ]

  ports {
    internal = 53
    external = 53
    protocol = "tcp"
  }
  ports {
    internal = 53
    external = 53
    protocol = "udp"
  }
  ports {
    internal = 80
    external = 8080
    protocol = "tcp"
  }

  volumes {
    volume_name    = docker_volume.pihole.name
    container_path = "/etc/pihole"
  }
}
