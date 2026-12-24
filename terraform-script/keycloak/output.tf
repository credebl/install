output "admin_client_secret" {
  value     = keycloak_openid_client.clients["client1"].client_secret
  sensitive = true
}

output "platform_client_secret" {
  value     = keycloak_openid_client.clients["client2"].client_secret
  sensitive = true
}

output "trust_client_secret" {
  value     = keycloak_openid_client.clients["client3"].client_secret
  sensitive = true
}

output "adeya_client_secret" {
  value     = keycloak_openid_client.clients["client4"].client_secret
  sensitive = true
}

output "realm_issuer" {
  value = "${trimsuffix(var.root_url, "/")}/realms/${var.realm}"
}

output "jwt_audience" {
  value = var.jwt_audience
}

resource "local_file" "env_file" {
  filename = "secret.env"
  content  = <<EOT
ADMIN_CLIENT_SECRET=${keycloak_openid_client.clients["client1"].client_secret}
CREDEBL_CLIENT_SECRET=${keycloak_openid_client.clients["client2"].client_secret}
TRUST_CLIENT_SECRET=${keycloak_openid_client.clients["client3"].client_secret}
ADEYA_CLIENT_SECRET=${keycloak_openid_client.clients["client4"].client_secret}
KEYCLOAK_REALM=${var.realm}
JWT_AUDIENCE=${var.jwt_audience}
EOT
}
