variable "env" {
    type= string
    default = "dev"
    description = "Environment of the site "
}

variable "site-name" {
    type= string
    default = "my-site"
    description = "The name of the site we are hosting"
}

variable "index-file-url" {
    type = string
    description = "Index file URL in github"

  
}