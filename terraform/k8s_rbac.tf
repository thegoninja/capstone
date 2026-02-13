# Kubernetes resources - will be enabled after EKS cluster is ready
# provider "kubernetes" {
#   host                   = module.eks.cluster_endpoint
#   cluster_ca_certificate = base64decode(module.eks.cluster_certificate_authority_data)
#   token                  = data.aws_eks_cluster_auth.bedrock.token
# }

# data "aws_eks_cluster_auth" "bedrock" {
#   name = module.eks.cluster_name
# }

# resource "kubernetes_cluster_role_binding" "bedrock_dev_view" {
#   metadata {
#     name = "bedrock-dev-view-binding"
#   }

#   role_ref {
#     api_group = "rbac.authorization.k8s.io"
#     kind      = "ClusterRole"
#     name      = "view"
#   }

#   subject {
#     kind      = "User"
#     name      = aws_iam_user.dev_view.name
#     api_group = "rbac.authorization.k8s.io"
#   }
# }