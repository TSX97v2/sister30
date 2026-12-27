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

variable "NOTIFLY_TOKEN" {
  description = "Netlify personal access token"
  type        = string
  sensitive   = true
  default     = "$NOTIFLY_TOKEN"
}

provider "netlify" {
  token = var.NOTIFLY_TOKEN
}

resource "null_resource" "netlify_deploy" {
  triggers = {
    frontend_files = sha1(join("", [
      for file in fileset("${path.module}/frontend", "**/*") :
      filesha1("${path.module}/frontend/${file}")
    ]))
  }

  provisioner "local-exec" {
    command = "npx --yes netlify-cli deploy --prod --dir=./frontend --auth=\"${var.NOTIFLY_TOKEN}\" --site=sister30"
  }
}
