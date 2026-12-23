variable "project" {
    default = "boutique"

}
variable "env"{
    default = "dev"
}
variable "public_subnet_cidr"{
    default = ["10.0.1.0/24", "10.0.11.0/24"]
}
variable "private_subnet_cidr"{
    default = ["10.0.21.0/24", "10.0.31.0/24"]
}
variable "database_subnet_cidr"{
    default = ["10.0.41.0/24", "10.0.51.0/24"]
}