#-----------------------------------
# 最新の Amazon Linux 2023 AMI を取得
#-----------------------------------
data "aws_ssm_parameter" "amazon_linux_2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-6.1-x86_64"
}

#-----------------------------------
# EC2 インスタンスを作成
#-----------------------------------
resource "aws_instance" "ec2" {
  ami           = data.aws_ssm_parameter.amazon_linux_2023.value
  instance_type = "t2.micro"
  associate_public_ip_address = true

  vpc_security_group_ids = [aws_security_group.app.id]
  iam_instance_profile = aws_iam_instance_profile.ec2_profile.name

  count = 2
  subnet_id = element([
    data.terraform_remote_state.vpc.outputs.subnets.public["wordpress-public-subnet-1a"].id,
    data.terraform_remote_state.vpc.outputs.subnets.public["wordpress-public-subnet-1c"].id
  ], count.index)

    tags = {
    Name = "wordpress-ec2-${count.index + 1}"
  }


  #-----------------------------------
  # rootボリューム
  #-----------------------------------
  root_block_device {
    volume_size = 8
    volume_type = "gp3" 
    delete_on_termination = true
    tags = {
      Name = "wordpress-root-volume-${count.index + 1}"
    }
  }
  
}

#-----------------------------------
# EIPの作成と関連付け
#-----------------------------------
resource "aws_eip" "ec2_eip" {
  count    = 2
  instance = aws_instance.ec2[count.index].id
  domain   = "vpc"
  
  tags = {
    Name = "wordpress-eip-${count.index + 1}"
  }
}