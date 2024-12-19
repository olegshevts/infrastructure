output "ip_address" {
    value = yandex_compute_instance.vm-1.network_interface.0.nat_ip_address
}

output "cloud_init_module" {
  value = var.cloud_init
}
