terraform {
  required_version = ">= 1.5" # Define la versión mínima de Terraform requerida
  required_providers {
    aws = {
      source  = "hashicorp/aws" # Fuente oficial del proveedor de AWS
      version = "~> 5.0"        # Usa versión 5.x compatible y estable
    }
  }
}

provider "aws" {
  region = var.region # Esta variable permite cambiar la región sin modificar código
}

module "sitio_web" {
  source = "./modules/s3_website" # Llama al módulo modularizado (no todo en un solo main)

  bucket_name  = var.bucket_name
  student_name = var.student_name
  tags         = var.tags
}