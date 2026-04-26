resource "yandex_vpc_network" "momo_network" {
  name = "momo-network"
}

resource "yandex_vpc_subnet" "momo_subnet_a" {
  name           = "momo-subnet-a"
  zone           = "ru-central1-a"
  network_id     = yandex_vpc_network.momo_network.id
  v4_cidr_blocks = ["10.10.0.0/24"]
}

resource "yandex_vpc_subnet" "momo_subnet_b" {
  name           = "momo-subnet-b"
  zone           = "ru-central1-b"
  network_id     = yandex_vpc_network.momo_network.id
  v4_cidr_blocks = ["10.20.0.0/24"]
}

resource "yandex_vpc_subnet" "momo_subnet_e" {
  name           = "momo-subnet-e"
  zone           = "ru-central1-e"
  network_id     = yandex_vpc_network.momo_network.id
  v4_cidr_blocks = ["10.30.0.0/24"]
}

resource "yandex_iam_service_account" "k8s_sa" {
  name = "momo-k8s-sa"
}

resource "yandex_resourcemanager_folder_iam_member" "k8s_clusters_agent" {
  folder_id = var.folder_id
  role      = "k8s.clusters.agent"
  member    = "serviceAccount:${yandex_iam_service_account.k8s_sa.id}"
}

resource "yandex_resourcemanager_folder_iam_member" "vpc_public_admin" {
  folder_id = var.folder_id
  role      = "vpc.publicAdmin"
  member    = "serviceAccount:${yandex_iam_service_account.k8s_sa.id}"
}

resource "yandex_kubernetes_cluster" "momo_k8s" {
  name       = "momo-k8s"
  network_id = yandex_vpc_network.momo_network.id

  master {
    regional {
      region = "ru-central1"

      location {
        zone      = yandex_vpc_subnet.momo_subnet_a.zone
        subnet_id = yandex_vpc_subnet.momo_subnet_a.id
      }

      location {
        zone      = yandex_vpc_subnet.momo_subnet_b.zone
        subnet_id = yandex_vpc_subnet.momo_subnet_b.id
      }

      location {
        zone      = yandex_vpc_subnet.momo_subnet_e.zone
        subnet_id = yandex_vpc_subnet.momo_subnet_e.id
      }
    }

    public_ip = true
  }

  service_account_id      = yandex_iam_service_account.k8s_sa.id
  node_service_account_id = yandex_iam_service_account.k8s_sa.id

  depends_on = [
    yandex_resourcemanager_folder_iam_member.k8s_clusters_agent,
    yandex_resourcemanager_folder_iam_member.vpc_public_admin
  ]
}

resource "yandex_kubernetes_node_group" "momo_nodes" {
  cluster_id  = yandex_kubernetes_cluster.momo_k8s.id
  name        = "momo-node-group"
  description = "Node group for momo-store"

  instance_template {
    platform_id = "standard-v3"

    network_interface {
      subnet_ids = [
        yandex_vpc_subnet.momo_subnet_e.id
      ]
      nat = true
    }

    resources {
      memory = 4
      cores  = 2
    }

    boot_disk {
      type = "network-hdd"
      size = 32
    }

    scheduling_policy {
      preemptible = true
    }

    container_runtime {
      type = "containerd"
    }
  }

  scale_policy {
    fixed_scale {
      size = 2
    }
  }

  allocation_policy {
    location {
      zone = yandex_vpc_subnet.momo_subnet_e.zone
    }
  }

  maintenance_policy {
    auto_repair  = true
    auto_upgrade = true
  }
}
