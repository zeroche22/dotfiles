data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"]
}

resource "cloudflare_zone" "main" {
  zone       = var.domain_name
  account_id = var.cloudflare_account_id
}

resource "aws_route53_zone" "dev" {
  name = "dev.${var.domain_name}"
}

resource "cloudflare_record" "dev_ns" {
  count   = 4
  zone_id = var.cloudflare_zone_id
  name    = "dev"
  type    = "NS"
  content   = aws_route53_zone.dev.name_servers[count.index]
  ttl     = 3600
}


resource "aws_key_pair" "admin" {
  key_name   = "admin-key"
  public_key = file("~/.ssh/id_ed25519.pub")
}

resource "aws_instance" "web_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  key_name      = aws_key_pair.admin.key_name
  vpc_security_group_ids = [aws_security_group.web_sg.id]
  tags = { Name = "web_server" }
}

resource "aws_instance" "app_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
  key_name      = aws_key_pair.admin.key_name
  vpc_security_group_ids = [aws_security_group.app_sg.id]
  tags = { Name = "app" }
}

resource "aws_route53_record" "web_a" {
  zone_id = aws_route53_zone.dev.zone_id
  name    = "web.dev.${var.domain_name}"
  type    = "A"
  ttl     = "300"
  records = [aws_instance.web_server.public_ip]
}

resource "aws_route53_record" "app_a" {
  zone_id = aws_route53_zone.dev.zone_id
  name    = "app.dev.${var.domain_name}"
  type    = "A"
  ttl     = "300"
  records = [aws_instance.app_server.public_ip]
}

