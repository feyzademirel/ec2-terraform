module "ec2_instance" {
  source = "../../ec2"

  region = "us-east-1"
  
  name            = "web-server"
  ami_id          = "ami-0c02fb55956c7d316"
  instance_type   = "t3.micro"
  subnet_id       = "subnet-*****"
  vpc_security_group_ids = ["sg-****"]
  key_name        = "demo"
  enable_public_ip = true

  root_volume_size = 20
  root_volume_type = "gp3"
  root_delete_on_termination = true
  ebs_skip_destroy = true
  iam_instance_profile = "ec2-ssm-role"
  
  ebs_volumes = [
    {
      device_name = "/dev/sdf"
      size        = 50
      type        = "gp3"
      throughput  = 125
      tags        = { Purpose = "data" }
    },
    {
      device_name = "/dev/sdg"
      size        = 125
      type        = "st1"
      tags        = { Purpose = "log" }
    },
    {
      device_name = "/dev/sdh"
      size        = 30
      type        = "gp3"
      tags        = { Purpose = "backup" }
    }
  ]
  user_data  = <<-EOF
              #!/bin/bash
              yum update -y
              EOF
  tags = {
    Environment = "production"
    Project     = "web-app"
  }
}
