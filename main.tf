# Dev-Infra-App Module
module "dev-infra-app" {
    source = "./infra-app"  
    env = "dev"
    bucket_name = "rahul-infra-app-bucket"
    instance_count = 1
    instance_type = "t2.micro"
    ec2_ami_id = "ami-091138d0f0d41ff90" # Ubuntu
  hash_key = "StudentID"
}



# Prd-Infra-App Module
module "prd-infra-app" {
    source = "./infra-app"  
    env = "prd"
    bucket_name = "rahul-infra-app-bucket"
    instance_count = 1
    instance_type = "t2.micro"
    ec2_ami_id = "ami-091138d0f0d41ff90" # Ubuntu
  hash_key = "StudentID"
}


# Stg-Infra-App Module
module "stg-infra-app" {
    source = "./infra-app"  
    env = "stg"
    bucket_name = "rahul-infra-app-bucket"
    instance_count = 1
    instance_type = "t2.micro"
    ec2_ami_id = "ami-091138d0f0d41ff90" # Ubuntu
  hash_key = "StudentID"
}

