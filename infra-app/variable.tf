variable "env" {
  description = "This is the env for my infra"
  type = string
}

variable "bucket_name" {
      description = "This is the env for my infra"
  type = string

}

variable "instance_count" {
    description = "This is no.of Ec2 Instances"
    type = number
}

variable "instance_type" {
    description = "This is the type of Ec2 Instances"
    type = string
}

variable "ec2_ami_id" {
    description = "This is the AMI ID for Ec2 Instances"
    type = string
}

variable "hash_key" {
    description = "This is the hash key for DynamoDB table"
    type = string   
}