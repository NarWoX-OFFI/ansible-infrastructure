output "web_ip" {
  value = "192.168.1.192"
}

output "db_ip" {
  value = "192.168.1.193"
}

resource "local_file" "ansible_inventory" {
  filename = "${path.module}/../inventory/hosts_dynamic.yml"
  content  = <<-EOT
  all:
    vars:
      ansible_user: rudolph
      ansible_ssh_private_key_file: ~/.ssh/id_ansible
      ansible_python_interpreter: /usr/bin/python3
    children:
      webservers:
        hosts:
          srv-web-01:
            ansible_host: 192.168.1.192
      dbservers:
        hosts:
          srv-db-01:
            ansible_host: 192.168.1.193
  EOT
}
