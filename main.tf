provider "google" {
  project = var.project_id
  region  = var.region
}


module "network" {
  source = "./modules/network"
  vpc_name = var.vpc_name
}


module "tf-instance-1" {
  source     = "./modules/instances"
  name       = "tf-instance-1"
  zone       = var.zone
  subnetwork = module.network.subnet_01_self_link
  depends_on = [module.network]
}

module "tf-instance-2" {
  source     = "./modules/instances"
  name       = "tf-instance-2"
  zone       = var.zone
  subnetwork = module.network.subnet_02_self_link
  depends_on = [module.network]
}

module "firewall" {
  source     = "./modules/firewall"
  vpc_name = var.vpc_name
  depends_on = [module.network]
}


module "storage" {
  source = "./modules/storage"
  bucket_name = var.bucket_name
}


# terraform {
#   backend "gcs" {
#     bucket  = "# SUBSTITUA PELO NOME DO BUCKET"
#     prefix  = "terraform/state"
#   }
# }
