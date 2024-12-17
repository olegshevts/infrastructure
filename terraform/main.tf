module "yandex_cloud_instance" {
	source = "./modules/tf-yc-instance"
	subnet_id     = module.yandex_cloud_network.yandex_vpc_subnets.id
        instance_zone = var.instance_zone
	cloud_init    = file("${path.module}/cloud-init.yaml") # Чтение файла cloud-init
}

module "yandex_cloud_network" {
    source = "./modules/tf-yc-network"
    instance_zone = var.instance_zone  

}
