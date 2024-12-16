output "yandex_vpc_subnets" {
  description = "Информация о подсети"
  value = {
    id     = data.yandex_vpc_subnet.default.id
    zone   = data.yandex_vpc_subnet.default.zone
    name   = data.yandex_vpc_subnet.default.name
    cidr   = data.yandex_vpc_subnet.default.v4_cidr_blocks[0]
  }
}
