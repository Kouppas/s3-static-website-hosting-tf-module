variable "env" {
    type= string
    default = "dev"
    description = "Environment of the site "
}

variable "site_name" {
    type= string
    default = "my-site"
    description = "The name of the site we are hosting"
}

variable "index_file_url" {
    type = string
    description = "Index file URL in github"

  
}