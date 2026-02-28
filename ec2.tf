module "ec2" {
  source = "../Terraform_aws_instance_module"

  project      = var.project
  env          = var.env
  ami_id       = data.aws_ami.example.id
  sg_group_id  = var.sg_group_id

  instance_type = "t3.small"

  tags = {
    Name = "${var.project}-${var.env}"
  }
}