resource "time_sleep" "wait_for_ip" {
  create_duration = "1m"  # Wait for 1 minute to allow AWS to allocate the IP
}

resource "null_resource" "validate_ip" {
  provisioner "local-exec" {
    interpreter = ["PowerShell", "-Command"]
    command     = <<-EOT
      $publicIp = "${aws_instance.vm.public_ip}"
      if ([string]::IsNullOrWhiteSpace($publicIp)) {
        Write-Error "Public IP address was not assigned."
        exit 1
      }
      Write-Output "Public IP address assigned: $publicIp"
    EOT
  }
  depends_on = [time_sleep.wait_for_ip]
}