terraform {
  backend "gcs" {
    bucket  = "tf-bill-usc1-prod"
  }
}

provider "google" {
  region = "us-central1"
}

locals {
  # paas
  infra_config = yamldecode(file("infra.yaml"))
  gke_config = yamldecode(file("gke.yaml"))
  k8s_config = yamldecode(file("k8s.yaml"))
}

module "infra" {
  source = "../tf-bill/infra"
  infra_config = merge(local.infra_config, {
    gke = local.gke_config
  })
}

module "gke" {
  source = "../tf-bill/gke"
  gke_config = merge(local.gke_config, {
    infra = merge(local.infra_config, module.infra)
  })
}

module "k8s" {
  source = "../tf-bill/k8s"
  k8s_config = merge(local.k8s_config, {
    infra = merge(local.infra_config, module.infra)
    gke = merge(local.gke_config, module.gke)
  })
}