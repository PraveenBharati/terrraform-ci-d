resource "aws_instance" "app" {
  ami           = "ami-0f58b397bc5c1f2e8"
  instance_type = "t2.micro"
  subnet_id     = var.subnet_id
  vpc_security_group_ids = [var.ec2_sg]

  user_data = <<-EOF
              #!/bin/bash
              yum install -y httpd
              systemctl start httpd
              echo "Hello from Terraform EC2" > /var/www/html/index.html
              EOF
}

resource "aws_lb_target_group_attachment" "attach" {
  target_group_arn = var.target_arn
  target_id        = aws_instance.app.id
  port             = 80
}