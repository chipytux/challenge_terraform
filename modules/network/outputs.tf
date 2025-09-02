output "subnet_01_self_link" {
  value = module.network.subnets_self_links["subnet-01"]
}

output "subnet_02_self_link" {
  value = module.network.subnets_self_links["subnet-02"]
}
