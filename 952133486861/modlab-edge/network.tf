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

resource "aws_route53_record" "cname_modlab_agent_cloudman_pro" {
  name    = "modlab-agent.cloudman.pro"
  zone_id = data.aws_route53_zone.Cloudman.zone_id
  records = ["a069ba8ad07be46d2acb2c38e73736a6-e5862b6b9b052022.elb.us-east-2.amazonaws.com"]
  ttl     = 300
  type    = "CNAME"
}
