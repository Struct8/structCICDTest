resource "aws_instance" "app_instance_this" {
  subnet_id                   = aws_subnet.private.id
  ami                         = "ami-028f404646f554997"
  associate_public_ip_address = false
  iam_instance_profile        = aws_iam_instance_profile.app_instance_this.name
  instance_type               = "t4g.nano"
  private_ip                  = "10.50.10.59"
  vpc_security_group_ids      = [aws_security_group.app_instance_this.id]
  cpu_options {
    core_count       = 2
    threads_per_core = 1
  }
  credit_specification {
    cpu_credits = "unlimited"
  }
  enclave_options {
    enabled = false
  }
  lifecycle {
    ignore_changes = [user_data, user_data_replace_on_change]
  }
  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }
  private_dns_name_options {
    enable_resource_name_dns_a_record    = false
    enable_resource_name_dns_aaaa_record = false
    hostname_type                        = "ip-name"
  }
  root_block_device {
    encrypted   = false
    iops        = 3000
    throughput  = 125
    volume_size = 8
    volume_type = "gp3"
    tags = {
      Environment = "dev"
      ManagedBy   = "terraform"
      Project     = "natlab"
      Name        = "natlab-dev-app"
    }
  }
  tags = {
    Name           = "natlab-dev-app"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
  depends_on = [aws_route_table_association.aws_route_table_association_private_private_2, aws_route.route_private_2_to_nat_instance_this_ipv4]
}

resource "aws_instance" "nat_instance_this" {
  subnet_id                   = aws_subnet.public.id
  ami                         = "ami-028f404646f554997"
  associate_public_ip_address = true
  iam_instance_profile        = aws_iam_instance_profile.nat_instance_this.name
  instance_type               = "t4g.nano"
  private_ip                  = "10.50.0.17"
  source_dest_check           = false
  user_data = <<-EOFUData
#!/bin/bash
# Turns an Amazon Linux 2023 instance into a NAT instance: IP forwarding on, and
# the traffic leaving through the primary interface masqueraded behind it.
set -euo pipefail

# A t4g.nano has 512 MB, and dnf is killed while it loads the repository
# metadata. A swap file gives it room.
if [ ! -f /swapfile ]; then
  dd if=/dev/zero of=/swapfile bs=1M count=1024
  chmod 600 /swapfile
  mkswap /swapfile
  swapon /swapfile
  echo "/swapfile none swap sw 0 0" >> /etc/fstab
fi

dnf install -y iptables-services

cat > /etc/sysctl.d/90-nat.conf <<'EOF'
net.ipv4.ip_forward = 1
EOF
sysctl --system

IFACE="$(ip route show default | awk '{print $5; exit}')"
iptables -t nat -A POSTROUTING -o "$IFACE" -j MASQUERADE
iptables -F FORWARD
service iptables save

systemctl enable --now iptables
EOFUData

  vpc_security_group_ids = [aws_security_group.nat_instance_this.id]
  cpu_options {
    core_count       = 2
    threads_per_core = 1
  }
  credit_specification {
    cpu_credits = "unlimited"
  }
  enclave_options {
    enabled = false
  }
  lifecycle {
    ignore_changes = [user_data_replace_on_change]
  }
  metadata_options {
    http_endpoint               = "enabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
  }
  private_dns_name_options {
    enable_resource_name_dns_a_record    = false
    enable_resource_name_dns_aaaa_record = false
    hostname_type                        = "ip-name"
  }
  root_block_device {
    encrypted   = false
    iops        = 3000
    throughput  = 125
    volume_size = 8
    volume_type = "gp3"
    tags = {
      Environment = "dev"
      ManagedBy   = "terraform"
      Project     = "natlab"
      Name        = "natlab-dev-nat"
    }
  }
  tags = {
    Name           = "natlab-dev-nat"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
  depends_on = [aws_route_table_association.aws_route_table_association_public_public_2, aws_route.route_public_2_to_this_2_ipv4]
}
