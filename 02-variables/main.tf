terraform {
  required_version = ">=1.14.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~>2.5"
    }
  }
}

variable "nombre_archivo" {
  description = "Nombre del archivo a crear"
  type        = string
  default     = "archivo-practica.txt"

}

variable "contenido_archivo" {
  description = "Contenido del archivo a crear"
  type        = string

}

resource "local_file" "archivo" {
  filename = "${path.module}/${var.nombre_archivo}"
  content  = var.contenido_archivo

}

