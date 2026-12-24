locals {
  clients = {
    client1 = {
      client_id = "adminClient"
    }
    client2 = {
      client_id = "credeblClient"
    }
    client3 = {
      client_id = "trustClient"
    }
    client4 = {
      client_id = "adeyaClient"
    }
  }

  # `roles` provides realm_access / resource_access and the built-in
  # `Audience resolve` mapper; `profile` and `email` provide email and
  # `ecosystem_access` claims; `credebl-audience` guarantees `aud` and
  # `client_id` on service-account tokens.
  default_client_scopes = [
    "web-origins",
    "acr",
    "profile",
    "roles",
    "basic",
    "email",
    keycloak_openid_client_scope.credebl_audience.name
  ]
}
