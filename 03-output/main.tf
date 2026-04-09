terraform {
  required_version = ">=1.14.0"

  required_providers {
    local = {
        source = "hashicorp/local"
        version = "~> 2.5"
    }
  }
}

variable "nombre_ususario" {
    type        = string
    description = "Nombre del usuario"
    default = "Fernando"
  
}

resource "local_file" "bienvenida" {
    filename = "${path.module}/bienvenida.txt"
    content = "Bienvenido ${var.nombre_ususario}, Terraform ya esta funcionando localmente!"
  
}

output "ruta_archivo" {
    description = "Ruta del Archivo Creado"
    value = local_file.bienvenida.filename
}

output "contenido_generado"{
    description = "Contenido que se escribio en el archivo"
    value = local_file.bienvenida.content
}