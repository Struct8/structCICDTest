resource "aws_route53_record" "Route53_Record_modlab_agent_modlab_agent_cloudman_pro" {
  for_each = {
    for dvo in aws_acm_certificate.modlab_agent.domain_validation_options : dvo.domain_name => dvo
    if dvo.domain_name == "modlab-agent.cloudman.pro"
  }
  name            = each.value.resource_record_name
  zone_id         = data.aws_route53_zone.Cloudman.zone_id
  allow_overwrite = true
  records         = [each.value.resource_record_value]
  ttl             = 300
  type            = each.value.resource_record_type
}
