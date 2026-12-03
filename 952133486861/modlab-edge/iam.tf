resource "aws_acm_certificate" "modlab_agent" {
  domain_name       = "modlab-agent.cloudman.pro"
  key_algorithm     = "RSA_2048"
  validation_method = "DNS"
  lifecycle {
    create_before_destroy = true
  }
  options {
    certificate_transparency_logging_preference = "ENABLED"
  }
  tags = {
    Name           = "modlab_agent"
    State          = "modlab-edge"
    Struct8Creator = "rmay struct"
  }
}

resource "aws_acm_certificate_validation" "Validation_modlab_agent" {
  certificate_arn         = aws_acm_certificate.modlab_agent.arn
  validation_record_fqdns = [for record in aws_route53_record.Route53_Record_modlab_agent_modlab_agent_cloudman_pro : record.fqdn]
}
