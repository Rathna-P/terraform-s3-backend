variable "environement"{
    description = "Environment name"
    type = string
    default = "dev"
}

variable "cidr_block"{
    description = "CIDR block for the VPC"
    type = string
    default = "10.0.0.0/16"
}


variable "subnet_cidr"{
    description = "CIDR for subnets"
    type = string
    default ="10.0.0.0/24"
}

variable "zone"{
    description = "Availability zone"
    type = string
    default = "ap-south-1"
}