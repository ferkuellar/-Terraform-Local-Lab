terraform {
  required_version = ">= 1.14.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

module "archivo_a" {
  source = "./modules/creador_archivo"

  nombre_archivo    = "archivo_a.txt"
  contenido_archivo = "El contenido del archivo A fue creado desde un modulo de Terraform."

}

module "archivo_b" {
  source = "./modules/creador_archivo"

  nombre_archivo    = "archivo_b.txt"
  contenido_archivo = "Segundo archivo generado reutilizando el mismo modulo."

}

output "ruta_archivo-a" {
  value = module.archivo_a.ruta_archivo

}

output "ruta_archivo-b" {
  value = module.archivo_b.ruta_archivo

}