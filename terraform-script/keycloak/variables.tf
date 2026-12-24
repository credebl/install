variable "realm" {
  type = string
}

variable "access_token_lifespan" {
  type = string
}

variable "sso_session_idle_timeout" {
  type = string
}

variable "realm_role" {
  type = string
}

variable "root_url" {
  type = string
}

variable "redirect_url" {
  type = string
}

variable "username" {
  type = string
}

variable "password" {
  type = string
}

variable "trust_client_role" {
  type = string
}

variable "jwt_audience" {
  type        = string
  default     = "account"
  description = "Custom audience value added to access tokens and allowed by the API gateway (JWT_AUDIENCE / JWT_MOBILE_AUDIENCE)."
}