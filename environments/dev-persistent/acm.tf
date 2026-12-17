resource "aws_acm_certificate" "wildcard" {
  domain_name       = "*.kenedevops.online"
  validation_method = "DNS"

  lifecycle {
    create_before_destroy = true
    prevent_destroy       = true
  }
}

# Waits until ACM reports the certificate ISSUED, which needs the
# validation CNAME to exist in the Namecheap DNS zone.
resource "aws_acm_certificate_validation" "wildcard" {
  certificate_arn = aws_acm_certificate.wildcard.arn

  timeouts {
    create = "10m"
  }
}