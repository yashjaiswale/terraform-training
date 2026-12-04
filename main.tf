//Get all groups
/*
data "akamai_groups" "my_groups" {
}

output "my_groups" {
  value = data.akamai_groups.my_groups
}
*/
data "akamai_group" "my_group_id" {
  group_name  = "training"
  contract_id = "ctr_V-3YSNQK2"
}

output "my_group_id" {
  value = data.akamai_group.my_group_id
}

/*
//Get all appsec_configurations
data "akamai_appsec_configuration" "my_appsec_configurations" {
}

output "my_appsec_configurations" {
  value = data.akamai_appsec_configuration.my_appsec_configurations
}
*/
data "akamai_appsec_configuration" "my_appsec_configuration" {
  name = "whitehouse"
}

output "my_appsec_configuration" {
  value = data.akamai_appsec_configuration.my_appsec_configuration
}

data "akamai_property" "my_property" {
  name = "whitehouse"
}

output "my_property" {
  value = data.akamai_property.my_property
}