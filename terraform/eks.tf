module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "21.15.1"

  name               = "project-bedrock-cluster"
  kubernetes_version = "1.29"

  vpc_id = aws_vpc.bedrock.id

  subnet_ids = [
    aws_subnet.private_a.id,
    aws_subnet.private_b.id
  ]

  endpoint_private_access = true
  endpoint_public_access  = true

  enabled_log_types = [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"
  ]

  enable_irsa = true

  eks_managed_node_groups = {
    default = {
      desired_size = 1
      min_size     = 1
      max_size     = 2

      kubernetes_version = "1.29"

      instance_types = ["t3.small"]
      ami_type       = "AL2_x86_64"
      disk_size      = 20
    }
  }

  tags = {
    Project = "barakat-2025-capstone"
  }
}