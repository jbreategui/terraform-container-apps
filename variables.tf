variable "student_name" {
  description = "Nombre o iniciales del alumno (solo minusculas y numeros)"
  type        = string
}

variable "student_id" {
  description = "ID unico del alumno (ej: 01, 02...)"
  type        = string
}

variable "resource_group_name" {
  description = "Nombre del Resource Group asignado al alumno"
  type        = string
}

variable "container_image" {
  description = "Imagen de contenedor publica a desplegar"
  type        = string
  default     = "nginx:latest"
}
