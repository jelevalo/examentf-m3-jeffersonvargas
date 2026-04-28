resource "aws_s3_bucket" "web_bucket" {
  bucket = var.bucket_name # Crea el bucket con nombre dinámico desde variables
  tags   = var.tags        # Aplica las etiquetas obligatorias a este recurso
}

resource "aws_s3_bucket_website_configuration" "web_config" {
  bucket = aws_s3_bucket.web_bucket.id # Vincula la config al bucket creado arriba
  index_document {
    suffix = "index.html" # Indica a S3 qué archivo cargar por defecto
  }
}

resource "aws_s3_bucket_public_access_block" "public_access" {
  bucket = aws_s3_bucket.web_bucket.id
  block_public_acls       = false # Permite aplicar ACLs públicas
  block_public_policy     = false # Permite políticas de acceso público
  ignore_public_acls      = false # Respeta las ACLs configuradas
  restrict_public_buckets = false # No restringe el bucket a solo acceso privado
}

resource "aws_s3_bucket_policy" "allow_public_read" {
  bucket = aws_s3_bucket.web_bucket.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Sid       = "PublicReadGetObject"
      Effect    = "Allow"
      Principal = "*"
      Action    = "s3:GetObject"
      Resource  = "${aws_s3_bucket.web_bucket.arn}/*" # Permite leer cualquier objeto
    }]
  })
}

resource "aws_s3_object" "html_file" {
  bucket       = aws_s3_bucket.web_bucket.id
  key          = "index.html"           # Nombre del archivo dentro de S3
  source       = "${path.root}/index.html" # Ruta al archivo local del proyecto
  content_type = "text/html"            # Define el tipo MIME para navegadores
}

resource "aws_s3_bucket_ownership_controls" "ownership" {
  bucket = aws_s3_bucket.web_bucket.id
  rule {
    object_ownership = "BucketOwnerPreferred" # Requisito moderno de AWS para políticas públicas
  }
  depends_on = [aws_s3_bucket_public_access_block.public_access] # Ejecuta en orden correcto
}
