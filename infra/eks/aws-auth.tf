# module "aws_auth" {
#   source  = "terraform-aws-modules/eks/aws//modules/aws-auth"
#   version = "20.8.3"

#   manage_aws_auth_configmap = true

#   aws_auth_users = [
#     {
#       userarn  = "arn:aws:iam::101248947739:user/Swaroop"
#       username = "admin"
#       groups   = ["system:masters"]
#     }
#   ]

#   depends_on = [module.eks]
# }
# #