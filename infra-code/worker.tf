module "worker" {
  source = "./modules/workers"
  count  = 1

  name                    = "Worker-${count.index}"
  environment             = var.environment
  instance_type           = "t2.micro"
  instance_ami_id         = data.aws_ami.ubuntu_ami.id
  vpc_id                  = module.vpc.vpc_id
  key_name                = var.key_name
  vpc_sg_id               = []
  subnet_id               = tolist(module.vpc.public_subnets_id)[0]
  worker_role_name        = module.jenkins.jenkins_iam_role_name

  ingress_cidrs = {
    ssh_port    = ["172.20.0.0/16", "11.12.13.14/32"]
    worker_port = ["${module.jenkins.jenkins_private_ip}/32"]
  }

  additional_ingress_rule = [
    {
      from_port   = 4243
      to_port     = 4300
      protocol    = "TCP"
      description = "Allow Access to Docker API from jenkins"
      cidr_blocks = join(",", ["${module.jenkins.jenkins_private_ip}/32"])
    },
    {
      from_port   = 32768
      to_port     = 35000
      protocol    = "TCP"
      description = " Docker to assign a host port for Jenkins to connect to the container. "
      cidr_blocks = join(",", ["${module.jenkins.jenkins_private_ip}/32"])
    }
  ]

  user_data = file("./files/worker.sh")

  tags = merge(
    var.tags,
    {
      dept     = "ci"
      sub_dept = "ci-worker"
    }
  )

}

output "workers_public_ip" {
  value = {
    pub_ip = [for vm in module.worker : vm.worker_public_ip],
    pri_ip = [for vm in module.worker : vm.worker_private_ip],
  }
  depends_on = [
    module.worker
  ]
}