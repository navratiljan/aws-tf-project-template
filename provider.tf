provider "aws" {
    region = var.region

    dynamic "ignore_tags" {
        for_each = var.ignore_tags ? [1] : []
        content {
            key_prefixes = [""]
        
        }
    }

    default_tags {
        tags = local.tags
    }
}