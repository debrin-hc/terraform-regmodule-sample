terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

# 1. random_string
resource "random_string" "example" {
  length  = 16
  special = true
}

# 2. random_password
resource "random_password" "example" {
  length           = 20
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

# 3. random_integer
resource "random_integer" "example" {
  min = 1
  max = 1000
}

# 4. random_id
resource "random_id" "example" {
  byte_length = 8
}

# 5. random_uuid
resource "random_uuid" "example" {}

# 6. random_pet
resource "random_pet" "example" {
  length    = 2
  separator = "-"
}

# 7. random_shuffle
resource "random_shuffle" "example" {
  input        = ["us-east-1", "us-west-1", "eu-west-1", "ap-southeast-1"]
  result_count = 2
}

# 8. random_bytes
resource "random_bytes" "example" {
  length = 16
}

# 9. random_string (numeric-only configuration)
resource "random_string" "numeric_only" {
  length  = 8
  special = false
  upper   = false
  lower   = false
  numeric = true
}

# 10. random_integer (dice roll simulation)
resource "random_integer" "dice_roll" {
  min = 1
  max = 6
}
