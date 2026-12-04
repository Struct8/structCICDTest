moved {
  from = aws_security_group_rule.rule_node_to_cluster_tcp_443
  to   = aws_security_group_rule.cluster
}

moved {
  from = aws_security_group_rule.rule_cluster_to_node_tcp_10251
  to   = aws_security_group_rule.node_ingress_cluster_10251_webhook
}

moved {
  from = aws_security_group_rule.rule_cluster_to_node_tcp_443
  to   = aws_security_group_rule.node_ingress_cluster_443
}

moved {
  from = aws_security_group_rule.rule_cluster_to_node_tcp_4443
  to   = aws_security_group_rule.node_ingress_cluster_4443_webhook
}

moved {
  from = aws_security_group_rule.rule_cluster_to_node_tcp_6443
  to   = aws_security_group_rule.node_ingress_cluster_6443_webhook
}

moved {
  from = aws_security_group_rule.rule_cluster_to_node_tcp_8443
  to   = aws_security_group_rule.node_ingress_cluster_8443_webhook
}

moved {
  from = aws_security_group_rule.rule_cluster_to_node_tcp_9443
  to   = aws_security_group_rule.node_ingress_cluster_9443_webhook
}

moved {
  from = aws_security_group_rule.rule_cluster_to_node_tcp_8080
  to   = aws_security_group_rule.node_ingress_cluster_app_http
}

moved {
  from = aws_security_group_rule.rule_cluster_to_node_tcp_10250
  to   = aws_security_group_rule.node_ingress_cluster_kubelet
}

moved {
  from = aws_security_group_rule.rule_node_to_this_tcp_5432
  to   = aws_security_group_rule.this
}
