variable "token" {
  description = "OAuth-токен для аутентификации"
  type        = string
  sensitive   = true
}

variable "cloud_id" {
  description = "Идентификатор облака в Yandex Cloud"
  type        = string
}

variable "folder_id" {
  description = "Идентификатор папки в Yandex Cloud"
  type        = string
}

variable "instance_zone" {
  default     = "ru-central1-a"
  type        = string
  description = "Instance availability zone"
  validation {
    condition     = contains(toset(["ru-central1-a", "ru-central1-b", "ru-central1-c"]), var.instance_zone)
    error_message = "Значение переменной 'zone' должно быть одним из: 'ru-central1-a', 'ru-central1-b', 'ru-central1-c'."
   }
  sensitive = true
  nullable = false
} 

#variable "cloud_init" {
#  description = "Содержимое файла cloud-init"
#  type        = string
#}

