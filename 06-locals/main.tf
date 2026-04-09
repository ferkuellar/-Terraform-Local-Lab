terraform {
  required_version = ">= 1.14.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

variable "project_name" {
  type    = string
  default = "terraform-lab"
}

variable "owner" {
  type        = string
  description = "The owner of the project"
  default     = "Fernando Cuellar"

}

variable "enviroment" {
  type        = string
  description = "The enviroment of the project"
  default     = "dev"

}

locals {
  normalized_project = lower(replace(var.project_name, " ", "-"))
  file_name          = "${local.normalized_project}-${var.enviroment}.txt"

  common_tags = {
    project    = local.normalized_project
    owner      = var.owner
    enviroment = var.enviroment
  }
  file_content = <<EOT
Proyecto        : ${local.common_tags.project}
Responsable     : ${local.common_tags.owner}
Ambiente        : ${local.common_tags.enviroment}
Ruta modulo     : ${path.module}
EOT
}

resource "local_file" "locals_demo" {
  filename = "${path.module}/${local.file_name}"
  content  = local.file_content

}

output "generated_file" {
  value = local_file.locals_demo.filename

}

output "common_tags" {
  value = local.common_tags


}

