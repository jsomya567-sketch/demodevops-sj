variable "content" {
  description = "the content of the file"
  type        = string
  default     = "hello world,new content"
}

variable "aws_access_key" {
  description = "AWS access key"
  type        = string
}
variable "aws_secret_key" {
  description = "AWS secret key"
  type        = string
}

variable "aws_region" {
  description = "AWS region"
  type        = string
}

variable "azurerm_access_key" {
  description = "Azure access key"
  type        = string
}

variable "azurerm_subscription_id" {
  description = "Azure subscription ID"
  type        = string
}

variable "azurerm_client_id" {
  description = "Azure client ID"
  type        = string
}

variable "azurerm_client_secret" {
  description = "Azure client secret"
  type        = string
}

variable "azurerm_tenant_id" {
  description = "Azure tenant ID"
  type        = string
}
