output "web_ip" {
  value = "192.168.1.192"
}

output "db_ip" {
  value = "192.168.1.193"
}

resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../inventory/hosts_dynamic.yml"
  content  = templatefile("${path.module}/templates/hosts_dynamic.yml.tpl", {
    web_ip = "192.168.1.192"
    db_ip  = "192.168.1.193"
  })
}
