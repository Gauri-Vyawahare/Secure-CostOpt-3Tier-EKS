resource "aws_launch_template" "web" {
  name_prefix   = "3tier-web-"
  image_id      = "ami-0c55b159cbfafe1f0"  # Ubuntu 22.04 LTS (update if needed)
  instance_type = "t3.micro"
  key_name      = null  # Optional: add your key

  iam_instance_profile {
    name = aws_iam_instance_profile.web.name
  }

  network_interfaces {
    associate_public_ip_address = false
    security_groups             = [var.web_sg_id]
    delete_on_termination       = true
  }

  user_data = base64encode(<<-EOF
    #!/bin/bash
    echo "Hello from 3-Tier Web Tier!" > /var/www/html/index.html
    sudo apt update -y
    sudo apt install nginx -y
    sudo systemctl start nginx
    sudo systemctl enable nginx
    EOF
  )

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = "3tier-web-template"
  }
}

resource "aws_autoscaling_group" "web" {
  name                = "3tier-web-asg"
  vpc_zone_identifier = var.private_subnets
  desired_capacity    = 2
  min_size            = 1
  max_size            = 4
  health_check_type   = "ELB"
  target_group_arns   = [var.target_group_arn]

  mixed_instances_policy {
    instances_distribution {
      on_demand_percentage_above_base_capacity = 20
      spot_allocation_strategy                 = "lowest-price"
    }

    launch_template {
      launch_template_specification {
        launch_template_id = aws_launch_template.web.id
        version            = "$Latest"
      }
    }
  }

  tag {
    key                 = "Name"
    value               = "3tier-web-instance"
    propagate_at_launch = true
  }
}

resource "aws_iam_instance_profile" "web" {
  name = "3tier-web-profile"
  role = var.iam_role_arn
}