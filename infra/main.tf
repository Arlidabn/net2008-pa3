terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "net" {
  name = "pa3-net"
}

resource "docker_volume" "out" {
  name = "pa3-out"
}

resource "docker_image" "debian" {
  name         = "debian:bookworm-slim"
  keep_locally = true
}

resource "docker_container" "app" {
  name     = "pa3-app"
  image    = "net2008-pa3:1.0"
  must_run = false
  command  = ["/data/access.log", "/out"]

  labels {
    label = "owner"
    value = var.student_id_last4
  }

  volumes {
    volume_name    = docker_volume.out.name
    container_path = "/out"
  }

  volumes {
    host_path      = abspath("${path.module}/../data")
    container_path = "/data"
    read_only      = true
  }

  networks_advanced {
    name = docker_network.net.name
  }
}

resource "docker_container" "report" {
  name    = "pa3-report"
  image   = docker_image.debian.image_id
  command = ["sleep", "infinity"]

  labels {
    label = "owner"
    value = var.student_id_last4
  }

  ports {
    internal = 80
    external = var.report_port
  }

  volumes {
    volume_name    = docker_volume.out.name
    container_path = "/out"
  }

  networks_advanced {
    name = docker_network.net.name
  }

  depends_on = [docker_container.app]
}
