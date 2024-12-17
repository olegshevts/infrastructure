resource "yandex_compute_instance" "vm-1" {
    name = "std-ext-013-24"
    zone = var.instance_zone

    # Конфигурация ресурсов:
    # количество процессоров и оперативной памяти
    resources {
        cores  = 2
        memory = 2
    }

    # Загрузочный диск:
    # здесь указывается образ операционной системы
    # для новой виртуальной машины
    boot_disk {
        initialize_params {
            image_id = "fd805qs1mn3n0casp7lt"
	    size = 5
        }
    }

    # Сетевой интерфейс:
    # нужно указать идентификатор подсети, к которой будет подключена>
    network_interface {
        #subnet_id = "e9bthtjlsk6ln3tgqtvn"
	subnet_id = var.subnet_id
        nat       = true
    }
   # Метаданные машины:
    # здесь можно указать скрипт, который запустится при создании ВМ
    # или список SSH-ключей для доступа на ВМ
    metadata = {
        ssh-keys = "ubuntu:${file("~/.ssh/id_rsa.pub")}"
        user-data = var.cloud_init
#cloud-config
#users:
#  - name: ansible
#    groups: ansible
#    sudo: ALL=(ALL) NOPASSWD:ALL
#    shell: /bin/bash
#    ssh-authorized-keys:
#      - ${file("~/.ssh/id_rsa.pub")}
#runcmd:
#  - groupadd ansible
#  - useradd -m -g ansible ansible
#EOF
    }
}

