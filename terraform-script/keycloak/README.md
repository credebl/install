# CREDEBL Keycloak Terraform Configuration

This directory contains Terraform Infrastructure as Code (IaC) for automatically configuring Keycloak identity and access management for the CREDEBL platform.

## What It Does

The Terraform configuration automates the complete setup of Keycloak for CREDEBL, including:

### Identity Infrastructure Setup
- **Realm Creation**: Creates a dedicated `credebl-platform` realm for the application
- **Client Configuration**: Sets up clients
- **Role Management**: Defines and assigns roles for access control
- **Service Account Setup**: Configures service accounts for inter-service authentication
- **Security Configuration**: Implements proper token lifespans and session management

### Clients Created
1. **adminClient** - Administrative access for platform management
2. **credeblClient** - Main platform client for user authentication
3. **trustClient** - Client for trust-based operations
4. **adeyaClient** - Mobile client (`azp` expected by the `mobile-jwt` strategy)

### API Gateway JWT Verification
The realm is configured with RS256 signing and the default client scopes (`web-origins`, `acr`, `profile`, `roles`, `basic`, `email`, `credebl-audience`) on every client. The `credebl-audience` client scope carries:
- an **Audience** mapper (`oidc-audience-mapper`) adding `var.jwt_audience` (default `account`) to the `aud` claim of access tokens;
- a **User Session Note** mapper emitting `client_id` so service-account tokens are recognised without `sid`.

The `roles` scope provides `resource_access` and the built-in `Audience resolve` mapper; `profile` and `email` provide `email` and `ecosystem_access`. `setup.sh` wires the matching gateway variables into `.env`: `JWT_TRUSTED_ISSUERS`, `KEYCLOAK_JWKS_URI`, `KEYCLOAK_MANAGEMENT_ADEYA_CLIENT_ID`, `JWT_AUDIENCE`, and `JWT_MOBILE_AUDIENCE`. If you change `jwt_audience` in `terraform.tfvars`, update `JWT_AUDIENCE` and `JWT_MOBILE_AUDIENCE` in `.env` to include the same value.

### Role-Based Access Control (RBAC)
- **Realm Roles**: `holder` role for credential holders
- **Trust Roles**: `trust-client-role` for trust-based operations

## Prerequisites

### Required Software
- **Terraform / OpenTofu** (>= 1.0)
- **Keycloak Server** 26.8.4+ (running and accessible)
- **Network Access** to Keycloak admin endpoints

The configuration uses the maintained `keycloak/keycloak` provider (`~> 5.0`), which supports Keycloak 26.8's Admin REST API security changes. For existing Terraform state created with the older `mrparkers/keycloak` provider, run:

```bash
terraform state replace-provider -auto-approve registry.terraform.io/mrparkers/keycloak registry.terraform.io/keycloak/keycloak
terraform init -upgrade
```

## Configuration Files

### Core Terraform Files

#### `terraform.tfvars`
Contains actual configuration values:
```hcl
realm = "credebl-platform"
access_token_lifespan = "48h"
sso_session_idle_timeout = "48h"
realm_role = "holder"
root_url = "http://localhost:8080"
redirect_url = "http://localhost:3000/*"
username = "admin"
password = "admin"
trust_client_role = "trust-client-role"
jwt_audience = "account"
```

## Usage Instructions

### Initial Setup
1. **Modify terraform.tfvars:**

2. **Initialize Terraform:**
   ```bash
   terraform init
   ```

3. **Plan Deployment:**
   ```bash
   terraform plan
   ```

4. **Apply Configuration:**
   ```bash
   terraform apply
   ```

This Terraform configuration provides a robust, automated foundation for CREDEBL's identity and access management, ensuring secure and scalable authentication for the entire platform.