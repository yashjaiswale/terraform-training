resource "akamai_appsec_configuration" "orange" {
  name        = "orange-configuration"
  description = "Orange configuration for Akamai AppSec"
  group_id    = 278895
  contract_id = "V-3YSNQK2"
  host_names  = ["www.whitehouse.com", "whitehouse.akamaiuwebfraud.com"]
}

// Create new with default settings
resource "akamai_appsec_security_policy" "orange_policy" {
  config_id              = akamai_appsec_configuration.orange.config_id
  security_policy_name   = "orange-security-policy"
  security_policy_prefix = "org1"
}

// Copy an existing policy
resource "akamai_appsec_security_policy" "orange-policy2" {
  config_id                      = akamai_appsec_configuration.orange.config_id
  create_from_security_policy_id = akamai_appsec_security_policy.orange_policy.security_policy_id
  security_policy_name           = "orange-security-policy2"
  security_policy_prefix         = "org2"
}