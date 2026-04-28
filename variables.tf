variable "region" {
  description = "Región de AWS donde se desplegará la infraestructura"
  type        = string
}

variable "bucket_name" {
  description = "Nombre para el bucket S3"
  type        = string
}

variable "student_name" {
  description = "Nombre del estudiante osea yo"
  type        = string
}

variable "tags" {
  description = "Etiquetas obligatorias para cumplir el examen"
  type        = map(string)
}