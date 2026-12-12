resource "aws_instance" "vm" {
  ami                         = var.ami
  instance_type               = var.vm_size
  vpc_security_group_ids      = [aws_security_group.sg.id]
  user_data_replace_on_change = true

  tags = {
    Name = var.vm_name
  }

  user_data = <<-EOF
    #cloud-config
    package_update: true
    packages:
      - apache2
    write_files:
      - path: /var/www/html/welcome.html
        owner: root:root
        permissions: '0644'
        content: |
          <h1>Welcome to the Web Server!</h1>
    runcmd:
      - [systemctl, enable, --now, apache2]
    users:
      - name: ${var.admin_username}
        groups: sudo
        shell: /bin/bash
        sudo: ["ALL=(ALL) NOPASSWD:ALL"]
        lock_passwd: true
    EOF

  
}

output "vm_public_ip" {
  value = aws_instance.vm.public_ip
}

