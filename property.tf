resource "akamai_edge_hostname" "my_edge_hostname" {
  group_id      = 278895
  contract_id   = "V-3YSNQK2"
  product_id    = "prd_Adaptive_Media_Delivery"
  ip_behavior   = "IPV4"
  edge_hostname = "orange.com.edgesuite.net"
}

resource "akamai_property" "my_property" {
  group_id    = 278895
  contract_id = "V-3YSNQK2"
  product_id  = "prd_SPM"
  name        = "orange-property"
}

// Your default rule information
data "akamai_property_rules_builder" "my_default_rule" {
  rules_v2023_01_05 {
    name     = "default"
    comments = <<-EOT
      The behaviors in the default rule apply to all requests for the property hostnames unless another rule overrides these settings.
    EOT
    behavior {
      origin {
        origin_type           = "CUSTOMER"
        hostname              = "orange.org"
        forward_host_header   = "ORIGIN_HOSTNAME"
        cache_key_hostname    = "REQUEST_HOST_HEADER"
        compress              = true
        enable_true_client_ip = false
        http_port             = 80
      }
    }
    behavior {
      cp_code {
        value {
          id   = 12345
          name = "www.orange.com"
        }
      }
    }
    children = [
      data.akamai_property_rules_builder.compress_text_content.json
    ]
  }
}

// Your child rule information
data "akamai_property_rules_builder" "compress_text_content" {
  rules_v2023_01_05 {
    name = "Compress Text Content"
    behavior {
      gzip_response {
        behavior = "ALWAYS"
      }
    }
    criterion {
      content_type {
        match_operator       = "IS_ONE_OF"
        match_wildcard       = true
        match_case_sensitive = false
        values               = ["text/html*", "text/css*", "application/x-javascript*"]
      }
    }
  }
}

output "my_default_rule" {
  value = data.akamai_property_rules_builder.my_default_rule
}