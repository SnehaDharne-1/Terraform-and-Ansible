resource "aws_key_pair" "travelmemory" {
  key_name   = var.key_name
  public_key = file(pathexpand("~/.ssh/travelmemory-terraform-ansible.pub"))

  tags = {
    Name = var.key_name
  }
}