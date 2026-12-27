terraform {
  required_version = ">= 1.0"

  required_providers {
    netlify = {
      source  = "netlify/netlify"
      version = "~> 0.4"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

variable "NETLIFY_TOKEN" {
  description = "Netlify personal access token"
  type        = string
  sensitive   = true
  nullable    = true
  default     = null
}

provider "netlify" {
  token = var.NETLIFY_TOKEN
}

output "netlify_url" {
  description = "Публичная ссылка на развернутый сайт"
  value       = "https://sister30-project.netlify.app"
}

resource "null_resource" "netlify_deploy" {
  triggers = {
    frontend_files = sha1(join("", [
      for file in fileset("${path.module}/frontend", "**/*") :
      filesha1("${path.module}/frontend/${file}")
    ]))
  }

  provisioner "local-exec" {
    command = "npx --yes netlify-cli deploy --prod --no-build --dir=../frontend --auth=\"$NETLIFY_TOKEN\" --site=0041dfbb-b9e3-4e98-bdf0-4b770db45934"
  }
}
