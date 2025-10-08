output "region" {
  value = local.infra_config["vpc"]["region"]
}

output "gke_subnet_id" {
  value = module.infra.network["subnets"]["${local.infra_config["vpc"]["region"]}/bill-private-subnet"]["id"]
}
