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

variable "zone" {
  description = "Зона размещения ресурсов"
  type        = string
  default     = "ru-central1-a"
}
