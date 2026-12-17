resource "aws_eks_pod_identity_association" "external_secrets" {
  cluster_name    = module.eks.eks_cluster_name
  namespace       = "external-secrets"
  service_account = "external-secrets"
  role_arn        = data.terraform_remote_state.persistent.outputs.eso_role_arn
}