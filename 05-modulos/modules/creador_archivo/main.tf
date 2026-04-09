resource "local_file" "this" {
  filename = "${path.module}/${var.nombre_archivo}"
  content  = var.contenido_archivo
}