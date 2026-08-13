data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*-x86_64"]
  }
}

# IAM Role dengan izin terbatas: hanya boleh menulis ke bucket backup miliknya sendiri.
resource "aws_iam_role" "app" {
  name = "leave-app-role-${var.environment}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "ec2.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_role_policy" "app_backup_access" {
  name = "leave-app-backup-access-${var.environment}"
  role = aws_iam_role.app.id

  # Least privilege: hanya PutObject/GetObject ke bucket backup, bukan wildcard "*".
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "s3:PutObject",
          "s3:GetObject",
        ]
        Resource = "${var.backup_bucket_arn}/*"
      }
    ]
  })
}

resource "aws_iam_instance_profile" "app" {
  name = "leave-app-profile-${var.environment}"
  role = aws_iam_role.app.name
}

resource "aws_instance" "app" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  subnet_id              = var.subnet_id
  vpc_security_group_ids = [var.security_group_id]
  iam_instance_profile   = aws_iam_instance_profile.app.name

  # Nonaktifkan akses metadata IMDSv1 (mitigasi SSRF -> credential theft).
  metadata_options {
    http_tokens   = "required"
    http_endpoint = "enabled"
  }

  root_block_device {
    encrypted   = true
    volume_size = 20
    volume_type = "gp3"
  }

  tags = {
    Name = "leave-app-backend-${var.environment}"
  }
}
