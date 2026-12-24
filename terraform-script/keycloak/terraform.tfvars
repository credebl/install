realm = "credebl-platform" # Add Realm name

access_token_lifespan = "48h"

sso_session_idle_timeout = "48h"

realm_role = "holder"

root_url = "http://localhost:8080" # Add Keycloak Endpoint

redirect_url = "http://localhost:3000/*" # Add Redirect URL

username = "admin"

password = "admin"

trust_client_role = "trust-client-role"

# Custom audience added to access tokens; must match JWT_AUDIENCE / JWT_MOBILE_AUDIENCE
jwt_audience = "account"