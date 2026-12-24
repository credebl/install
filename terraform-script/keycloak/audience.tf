# The API gateway validates `iss`, `aud`, `alg` (RS256) and `client_id`/`sid` on
# every bearer token. Explicitly enforce the client scopes and protocol mappers
# that produce the claims the gateway requires, so a fresh realm works out of the
# box with the gateway's configuration-only JWT checks.

resource "keycloak_openid_client_scope" "credebl_audience" {
  realm_id               = keycloak_realm.my_realm.id
  name                   = "credebl-audience"
  description            = "Emits an allowed aud claim for API gateway JWT verification"
  include_in_token_scope = true
}

# Adds `aud` to access tokens even when no role client maps to an audience via
# the built-in `Audience resolve` mapper on the `roles` scope.
resource "keycloak_openid_audience_protocol_mapper" "credebl_audience" {
  realm_id                 = keycloak_realm.my_realm.id
  client_scope_id          = keycloak_openid_client_scope.credebl_audience.id
  name                     = "credebl-audience-mapper"
  included_custom_audience = var.jwt_audience
  add_to_access_token      = true
  add_to_id_token          = false
}

# Service-account tokens do not carry a `sid`. The gateway recognises them via
# `gty: client_credentials` or a non-UUID `client_id` claim. Keycloak creates a
# built-in `Client ID` mapper on clients; this mapper guarantees the claim on the
# shared scope as well without colliding with the built-in mapper name.
resource "keycloak_openid_user_session_note_protocol_mapper" "client_id_claim" {
  realm_id            = keycloak_realm.my_realm.id
  client_scope_id     = keycloak_openid_client_scope.credebl_audience.id
  name                = "credebl-client-id-claim"
  session_note        = "client_id"
  claim_name          = "client_id"
  claim_value_type    = "String"
  add_to_access_token = true
  add_to_id_token     = false
}
