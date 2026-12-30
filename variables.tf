variable "project_id" {
  type        = string
  description = "The GCP project to create resources in."
}

variable "region" {
  type        = string
  default     = "asia-south1"
  description = "Where to create regional resources."
}