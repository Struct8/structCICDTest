resource "aws_iam_instance_profile" "boundary-lab-asg_profile" {
  name = "boundary-lab-asg_profile"
  path = "/"
  role = aws_iam_role.boundary-lab-asg_role.name
  tags = {
    Name           = "boundary-lab-asg_profile"
    State          = "boundary-lab"
    Struct8Creator = "Contato Struct"
  }
}

resource "aws_iam_policy" "boundary-lab-fn-limit" {
  name = "boundary-lab-fn-limit"
  path = "/"
  policy = <<EOF
{
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents",
        "iam:GetPolicy",
        "iam:GetPolicyVersion",
        "iam:ListPolicyVersions",
        "iam:CreatePolicyVersion",
        "iam:DeletePolicyVersion"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "FunctionLimit"
    }
  ],
  "Version": "2012-10-17"
}
  EOF
  lifecycle {
    create_before_destroy = true
  }
  tags = {
    Name           = "boundary-lab-fn-limit"
    State          = "boundary-lab"
    Struct8Creator = "Contato Struct"
  }
}

resource "aws_iam_policy" "boundary-lab-quarantine" {
  name = "boundary-lab-quarantine"
  path = "/"
  policy = <<EOF
{
  "Statement": [
    {
      "Action": [
        "s3:GetObject",
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "InstanceLimit"
    }
  ],
  "Version": "2012-10-17"
}
  EOF
  lifecycle {
    create_before_destroy = true
    ignore_changes        = [policy]
  }
  tags = {
    Name           = "boundary-lab-quarantine"
    State          = "boundary-lab"
    Struct8Creator = "Contato Struct"
  }
}

resource "aws_iam_policy" "lambda_function_boundary-lab-response_st_boundary-lab" {
  name        = "lambda_function_boundary-lab-response_st_boundary-lab"
  description = "Access Policy for boundary-lab-response"
  policy = jsonencode({
  "Version": "2012-10-17",
  "Statement": [
    {
      "Effect": "Allow",
      "Action": [
        "iam:CreatePolicyVersion",
        "iam:DeletePolicyVersion",
        "iam:GetPolicy",
        "iam:GetPolicyVersion",
        "iam:ListPolicyVersions"
      ],
      "Resource": [
        "${aws_iam_policy.boundary-lab-quarantine.arn}"
      ],
      "Sid": "AllowEditPermissionsBoundary"
    }
  ]
})
}

resource "aws_iam_role" "boundary-lab-asg_role" {
  name                  = "boundary-lab-asg_role"
  assume_role_policy    = "{\"Statement\":[{\"Action\":\"sts:AssumeRole\",\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"ec2.amazonaws.com\"}}],\"Version\":\"2012-10-17\"}"
  force_detach_policies = false
  max_session_duration  = 3600
  path                  = "/"
  permissions_boundary  = aws_iam_policy.boundary-lab-quarantine.arn
  tags = {
    Name           = "boundary-lab-asg_role"
    State          = "boundary-lab"
    Struct8Creator = "Contato Struct"
  }
}

resource "aws_iam_role" "boundary-lab-response_role" {
  name                  = "boundary-lab-response_role"
  assume_role_policy    = "{\"Statement\":[{\"Action\":\"sts:AssumeRole\",\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"lambda.amazonaws.com\"}}],\"Version\":\"2012-10-17\"}"
  force_detach_policies = false
  max_session_duration  = 3600
  path                  = "/"
  permissions_boundary  = aws_iam_policy.boundary-lab-fn-limit.arn
  tags = {
    Name           = "boundary-lab-response_role"
    State          = "boundary-lab"
    Struct8Creator = "Contato Struct"
  }
}

resource "aws_iam_role" "boundary-lab-role" {
  name                  = "boundary-lab-role"
  assume_role_policy    = "{\"Statement\":[{\"Action\":\"sts:AssumeRole\",\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"ec2.amazonaws.com\"}}],\"Version\":\"2012-10-17\"}"
  force_detach_policies = false
  max_session_duration  = 3600
  path                  = "/"
  permissions_boundary  = "arn:aws:iam::aws:policy/job-function/ViewOnlyAccess"
  tags = {
    Name           = "boundary-lab-role"
    State          = "boundary-lab"
    Struct8Creator = "Contato Struct"
  }
}

resource "aws_iam_role_policy_attachment" "lambda_function_boundary-lab-response_st_boundary-lab_attach_boundary-lab-response_role" {
  policy_arn = aws_iam_policy.lambda_function_boundary-lab-response_st_boundary-lab.arn
  role       = aws_iam_role.boundary-lab-response_role.name
}
