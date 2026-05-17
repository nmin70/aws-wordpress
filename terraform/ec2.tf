
# ============================================================
# EC2 resources
# ============================================================
# AMI lookup
data "aws_ssm_parameter" "amazon_linux_2023" {
  name = var.amazonlinux_ami
}

# Instances
resource "aws_instance" "ec2" {
  ami                         = data.aws_ssm_parameter.amazon_linux_2023.value
  instance_type               = var.ec2_instance_type
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.app.id]
  iam_instance_profile        = aws_iam_instance_profile.ec2_profile.name
  count                       = var.instance_count
  subnet_id = element([
    data.terraform_remote_state.vpc.outputs.subnets.public["${var.project_tag}-public-subnet-1a"].id,
    data.terraform_remote_state.vpc.outputs.subnets.public["${var.project_tag}-public-subnet-1c"].id
  ], count.index)

  tags = {
    Name = "${var.project_tag}-ec2-${count.index + 1}"
  }



  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = var.root_volume_type
    delete_on_termination = true
    tags = {
      Name = "${var.project_tag}-root-volume-${count.index + 1}"
    }
  }

}


# Elastic IPs
resource "aws_eip" "ec2_eip" {
  count    = var.instance_count
  instance = aws_instance.ec2[count.index].id
  domain   = "vpc"

  tags = {
    Name = "${var.project_tag}-eip-${count.index + 1}"
  }
}