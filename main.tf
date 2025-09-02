provider "google" {
  project = var.project_id
  region  = var.region
  zone = var.zone
}


module "network" {
  source = "./modules/network"
  vpc_name = var.vpc_name
  region = var.region
}


module "tf-instance-1" {
  source     = "./modules/instances"
  name       = "tf-instance-1"
  zone       = var.zone
  subnetwork = "subnet-01"
  depends_on = [module.network]
}

module "tf-instance-2" {
  source     = "./modules/instances"
  name       = "tf-instance-2"
  zone       = var.zone
  subnetwork = "subnet-02"
  depends_on = [module.network]
}


# module "tf-instance-822329" {
#   source     = "./modules/instances"
#   name       = "tf-instance-822329"
#   zone       = var.zone
#   subnetwork = "subnet-02"
#   depends_on = [module.network]
# }


module "firewall" {
  source     = "./modules/firewall"
  vpc_name = var.vpc_name
  depends_on = [module.network]
}


module "storage" {
  source = "./modules/storage"
  bucket_name = var.bucket_name
}


terraform {
  backend "gcs" {
    bucket  = "tf-bucket-903975"
    prefix  = "terraform/state"
  }
}
