resource "null_resource" "init_environment" {
  provisioner "local-exec" {
    command = <<EOT
      docker compose up -d
      until nc -z localhost 4566; do sleep 2; done
    EOT
  }
}

module "vpc" {
  source     = "./modules/vpc"
  depends_on = [null_resource.init_environment]

  # Variáveis que o módulo vpc está exigindo:
  vpc_name       = "meu-app-vpc"
  vpc_cidr       = "10.0.0.0/16"
  public_subnets = ["10.0.1.0/24"]
  private_subnets = ["10.0.2.0/24"]
}

module "lb" {
  source            = "./modules/lb"
  depends_on        = [module.vpc]
  
  # Variáveis que o módulo lb está exigindo:
  vpc_id            = module.vpc.vpc_id
  public_subnet_ids = module.vpc.public_subnet_ids
}
