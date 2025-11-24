resource "aws_db_subnet_group" "this" {
  name       = "${var.db_name}-subnetgroup"
  subnet_ids = var.subnet_ids

  tags = {
    Name = "${var.db_name}-subnetgroup"
  }
}

resource "aws_db_instance" "this" {
  identifier              = "${var.db_name}-rds"
  allocated_storage       = 20
  engine                  = "postgres"
  engine_version          = "14"            # supported version (use region-supported version)
  instance_class          = var.instance_class
  db_name                 = var.db_name
  username                = var.db_username
  password                = var.db_password
  skip_final_snapshot     = true
  publicly_accessible     = false
  db_subnet_group_name    = aws_db_subnet_group.this.name
  vpc_security_group_ids  = var.vpc_sg_ids
  storage_type            = "gp2"

  tags = {
    Name = var.db_name
  }
}

output "address" {
  value = aws_db_instance.this.address
}
