# EKS Module - Financial Platform Kubernetes Cluster

# EKS Cluster
resource "aws_eks_cluster" "main" {
  name     = "${var.project_name}-${var.environment}-cluster"
  role_arn = aws_iam_role.cluster.arn
  version  = var.cluster_version

  vpc_config {
    subnet_ids              = var.subnet_ids
    endpoint_private_access = true
    endpoint_public_access  = true
    public_access_cidrs     = ["0.0.0.0/0"]
  }

  encryption_config {
    provider {
      key_arn = var.kms_key_id
    }
    resources = ["secrets"]
  }

  enabled_cluster_log_types = [
    "api",
    "audit",
    "authenticator",
    "controllerManager",
    "scheduler"
  ]

  depends_on = [
    aws_iam_role_policy_attachment.cluster_AmazonEKSClusterPolicy,
    aws_cloudwatch_log_group.cluster,
  ]

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-cluster"
    Type = "EKS Cluster"
  })
}

# CloudWatch Log Group for EKS
resource "aws_cloudwatch_log_group" "cluster" {
  name              = "/aws/eks/${var.project_name}-${var.environment}-cluster/cluster"
  retention_in_days = 30
  kms_key_id        = var.kms_key_id

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-cluster-logs"
    Type = "CloudWatch Log Group"
  })
}

# EKS Fargate Profiles
resource "aws_eks_fargate_profile" "main" {
  for_each = var.node_groups

  cluster_name           = aws_eks_cluster.main.name
  fargate_profile_name   = each.value.fargate_profile_name
  pod_execution_role_arn = aws_iam_role.fargate_pod_execution.arn
  subnet_ids             = each.value.subnet_ids

  selector {
    namespace = each.value.selectors[0].namespace
    labels    = each.value.selectors[0].labels
  }

  depends_on = [
    aws_iam_role_policy_attachment.fargate_pod_execution_AmazonEKSFargatePodExecutionRolePolicy,
  ]

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-fargate-${each.key}"
    Type = "EKS Fargate Profile"
  })
}

# IAM Role for EKS Cluster
resource "aws_iam_role" "cluster" {
  name = "${var.project_name}-${var.environment}-eks-cluster-role"

  assume_role_policy = jsonencode({
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "eks.amazonaws.com"
        }
      }
    ]
    Version = "2012-10-17"
  })

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-eks-cluster-role"
    Type = "IAM Role"
  })
}

# IAM Role for Fargate Pod Execution
resource "aws_iam_role" "fargate_pod_execution" {
  name = "${var.project_name}-${var.environment}-eks-fargate-pod-execution-role"

  assume_role_policy = jsonencode({
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Principal = {
          Service = "eks-fargate-pods.amazonaws.com"
        }
      }
    ]
    Version = "2012-10-17"
  })

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-eks-fargate-pod-execution-role"
    Type = "IAM Role"
  })
}

# IAM Role Policy Attachments
resource "aws_iam_role_policy_attachment" "cluster_AmazonEKSClusterPolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
  role       = aws_iam_role.cluster.name
}

resource "aws_iam_role_policy_attachment" "fargate_pod_execution_AmazonEKSFargatePodExecutionRolePolicy" {
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSFargatePodExecutionRolePolicy"
  role       = aws_iam_role.fargate_pod_execution.name
}

# Security Group for EKS Cluster
resource "aws_security_group" "cluster" {
  name_prefix = "${var.project_name}-${var.environment}-eks-cluster-"
  vpc_id      = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-eks-cluster-sg"
    Type = "Security Group"
  })
}

# Security Group for EKS Nodes
resource "aws_security_group" "node" {
  name_prefix = "${var.project_name}-${var.environment}-eks-node-"
  vpc_id      = var.vpc_id

  ingress {
    from_port = 0
    to_port   = 65535
    protocol  = "tcp"
    self      = true
  }

  ingress {
    from_port       = 443
    to_port         = 443
    protocol        = "tcp"
    security_groups = [aws_security_group.cluster.id]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-eks-node-sg"
    Type = "Security Group"
  })
}

# EKS Add-ons
resource "aws_eks_addon" "vpc_cni" {
  cluster_name  = aws_eks_cluster.main.name
  addon_name    = "vpc-cni"
  addon_version = "v1.14.1-eksbuild.1"

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-vpc-cni"
    Type = "EKS Add-on"
  })
}

resource "aws_eks_addon" "coredns" {
  cluster_name  = aws_eks_cluster.main.name
  addon_name    = "coredns"
  addon_version = "v1.10.1-eksbuild.1"

  depends_on = [aws_eks_fargate_profile.main]

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-coredns"
    Type = "EKS Add-on"
  })
}

resource "aws_eks_addon" "kube_proxy" {
  cluster_name  = aws_eks_cluster.main.name
  addon_name    = "kube-proxy"
  addon_version = "v1.28.1-eksbuild.1"

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-kube-proxy"
    Type = "EKS Add-on"
  })
}

resource "aws_eks_addon" "ebs_csi_driver" {
  cluster_name  = aws_eks_cluster.main.name
  addon_name    = "aws-ebs-csi-driver"
  addon_version = "v1.20.0-eksbuild.1"

  tags = merge(var.tags, {
    Name = "${var.project_name}-${var.environment}-ebs-csi-driver"
    Type = "EKS Add-on"
  })
}

