environment = "development"
region      = "us-east-2"

cluster_name = "testing"

vpc_cidr = "172.20.0.0/16"
public_subnets = {
  us-east-2a = "172.20.10.0/24",
  # us-east-2b = "172.20.30.0/24"
}
private_subnets = {
  us-east-2a = "172.20.20.0/24",
  # us-east-2b = "172.20.40.0/24"
}


tags = {
    environment = "development"
    team        = "devops"
    owner       = "terraform"
    dept        = "core"
}

## 02) Jenkins Vars

jenkins_instance_type = "t2.micro"
jenkins_ami_id        = "ami-05ba3a39a75be1ec4"
key_name              = "testing"

jenkins_additional_ingress = []

# curl -f -s -# https://ip-ranges.amazonaws.com/ip-ranges.json | jq -r '.prefixes[] | select(.service == "EC2_INSTANCE_CONNECT")'
# curl -f -s -# https://ip-ranges.amazonaws.com/ip-ranges.json | jq -r '.prefixes[] | select(.service == "EC2_INSTANCE_CONNECT" and .region == "ap-south-1") | .ip_prefix'
jenkins_ingress_cidrs = {
  ssh_port = [
    "11.12.13.13/32",   # myip
    "172.20.0.0/16",   # myip
  ]
  jenkins_port = [
    "172.20.0.0/16",
    "11.12.13.13/32",
  ]
}

