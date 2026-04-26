output "k8s_cluster_id" {
  value = yandex_kubernetes_cluster.momo_k8s.id
}

output "k8s_cluster_name" {
  value = yandex_kubernetes_cluster.momo_k8s.name
}

output "network_id" {
  value = yandex_vpc_network.momo_network.id
}
