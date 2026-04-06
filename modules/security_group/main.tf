data "aws_security_groups" "default" {
  filter {
    name   = "group-name"
    values = ["*default*"]
  }

  filter {
    name   = "vpc-id"
    values = [var.vpc_id]
  }
}

resource "aws_security_group" "lambda_security_group_ids" {
  name   = "sgLambda"
  vpc_id = var.vpc_id

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
  egress {
    from_port       = 0
    to_port         = 0
    protocol        = "-1"
    security_groups = data.aws_security_groups.default.ids
  }

  lifecycle {
    ignore_changes = [ingress, egress]
  }

  tags = {
    category = "security_groups"
    Name     = "SecurityGroupForLambda"
  }
}
