
variable "project_id" {
	type = string
}

variable "region" {
	type = string
}

variable "service_name" {
	type = string
}

variable "image" {
	type = string
}

variable "service_account" {
	type = string
}

variable "env_vars" {
	type    = map(string)
	default = {}
}

variable "min_instances" {
	type    = number
	default = 0
}

variable "max_instances" {
	type    = number
	default = 10
}

variable "concurrency" {
	type    = number
	default = 80
}
