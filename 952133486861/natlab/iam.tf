resource "aws_iam_instance_profile" "app_instance_this" {
  name = "natlab-dev-app-b0c22fedf608159b07a609fb11"
  path = "/"
  role = aws_iam_role.app_instance_this_1.name
  tags = {
    Name           = "app_instance_this"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_instance_profile" "nat_instance_this" {
  name = "natlab-dev-nat"
  path = "/"
  role = aws_iam_role.nat_instance_this_1.name
  tags = {
    Name           = "nat_instance_this"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_role" "app_instance_this_1" {
  name                  = "natlab-dev-app-3dc3451274a3a00a0c71328275"
  assume_role_policy    = "{\"Statement\":[{\"Action\":\"sts:AssumeRole\",\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"ec2.amazonaws.com\"},\"Sid\":\"EC2AssumeRole\"}],\"Version\":\"2012-10-17\"}"
  description           = "Session Manager access for natlab-dev-app"
  force_detach_policies = true
  max_session_duration  = 3600
  path                  = "/"
  tags = {
    Name           = "app_instance_this_1"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_role" "nat_instance_this_1" {
  name                  = "natlab-dev-nat"
  assume_role_policy    = "{\"Statement\":[{\"Action\":\"sts:AssumeRole\",\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"ec2.amazonaws.com\"}}],\"Version\":\"2012-10-17\"}"
  force_detach_policies = false
  max_session_duration  = 3600
  path                  = "/"
  tags = {
    Name           = "nat_instance_this_1"
    Environment    = "dev"
    ManagedBy      = "terraform"
    Project        = "natlab"
    State          = "natlab"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_iam_role_policy_attachment" "AmazonSSMManagedInstanceCore_to_app_instance_this_attach" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  role       = aws_iam_role.app_instance_this_1.name
}

resource "aws_iam_role_policy_attachment" "AmazonSSMManagedInstanceCore_to_app_instance_this_attach" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  role       = aws_iam_role.app_instance_this_1.name
}

resource "aws_iam_role_policy_attachment" "AmazonSSMManagedInstanceCore_to_nat_instance_this_attach" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  role       = aws_iam_role.nat_instance_this_1.name
}

resource "aws_iam_role_policy_attachment" "AmazonSSMManagedInstanceCore_to_nat_instance_this_attach" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
  role       = aws_iam_role.nat_instance_this_1.name
}
