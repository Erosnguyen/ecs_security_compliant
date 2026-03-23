#!/bin/bash

set -e

ROOT="aws-platform"

echo "🚀 Creating project structure: $ROOT"

# Root
mkdir -p $ROOT

#######################################
# DOCS
#######################################
mkdir -p $ROOT/docs/{architecture,decisions,compliance,runbooks}

touch $ROOT/docs/architecture/{ecs-runtime.md,gitops-control-plane.md,security-boundaries.md}

touch $ROOT/docs/decisions/{\
adr-0001-why-ecs.md,\
adr-0002-why-github-actions.md,\
adr-0003-why-argocd-control-plane.md,\
adr-0004-ack-vs-crossplane.md\
}

#######################################
# INFRA
#######################################
mkdir -p $ROOT/infra/envs/dev/{foundation,ecs-platform,eks-gitops-control-plane}
mkdir -p $ROOT/infra/envs/{stg,prod}

mkdir -p $ROOT/infra/modules/{\
vpc,\
ecr,\
ecs_cluster,\
ecs_service,\
alb,\
waf,\
security_hub,\
cloudtrail,\
config,\
guardduty,\
inspector,\
eks_argocd,\
iam\
}

#######################################
# GITOPS
#######################################
mkdir -p $ROOT/gitops/argocd/{bootstrap,projects,applications}
mkdir -p $ROOT/gitops/crossplane/{providers,compositions,claims}
mkdir -p $ROOT/gitops/environments/{dev,stg,prod}

#######################################
# APPS
#######################################
mkdir -p $ROOT/apps/api-service/{src,ecs,kustomize}
mkdir -p $ROOT/apps/worker-service

touch $ROOT/apps/api-service/Dockerfile

#######################################
# GITHUB ACTIONS
#######################################
mkdir -p $ROOT/.github/workflows

touch $ROOT/.github/workflows/{\
infra-plan.yml,\
infra-apply.yml,\
app-build.yml,\
app-scan.yml,\
app-release.yml,\
update-gitops-manifests.yml,\
export-compliance-evidence.yml\
}

#######################################
# SECURITY
#######################################
mkdir -p $ROOT/security/{baselines,evidence,privacy}

#######################################
# ROOT FILES
#######################################
touch $ROOT/README.md
touch $ROOT/.gitignore
touch $ROOT/.editorconfig
touch $ROOT/Makefile

#######################################
# OPTIONAL: ADD .gitkeep TO EMPTY DIRS
#######################################
echo "📌 Adding .gitkeep to empty directories..."

find $ROOT -type d -empty -exec touch {}/.gitkeep \;

#######################################
# DONE
#######################################
echo "✅ Project structure created successfully!"
echo "📂 Location: $(pwd)/$ROOT"