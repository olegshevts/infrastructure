variable "subnet_id" {
  description = "ID подсети для подключения"
  type        = string
}

variable "instance_zone" {
  description = "Зона доступности"
  type        = string
}

variable "cloud_init" {
  description = "Содержимое файла cloud-init"
  type        = string
}


