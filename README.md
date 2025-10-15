# GitOps CI/CD Pipeline with ArgoCD

## Overview
GitOps CI/CD pipeline implementing automated testing, security scanning, and comprehensive observability using GitHub Actions and ArgoCD.

## Pipeline Architecture

### Trigger Strategy
- **Pull Request**: Validation, testing, and pre-deployment build
- **Push to Main**: Build, push, and GitOps deployment
- **Branch Name Validation**: Enforced naming policy requiring environment keywords
- **Environment Detection**: Automatic targeting based on branch name patterns
  - Branches containing `dev` → Dev environment
  - Branches containing `staging` → Staging environment  
  - Branches containing `production` → Production environment

### Design 
- **GitOps Workflow**: ArgoCD manages all deployments via Git state
- **Build Once, Deploy Anywhere**: Single Docker image deployed to multiple environments
- **Environment Parity**: Consistent deployment process with environment-specific configurations
- **Separation of Concerns**: CI builds artifacts, CD deploys via GitOps

## Pipeline Stages

### Stage 1: Environment Validation (PR Only)
- **Branch Name Validation**: Enforced naming policy with environment keywords
- **Environment Detection**: Determines target deployment environment
- **Early Failure**: Prevents resource waste on invalid branch names

### Stage 2: Code Quality & Testing (PR Only)
- **SAST Scanning**: SonarQube static code analysis
- **Unit Testing**: Node.js test suite execution
- **Dependency Security**: npm audit for vulnerable packages
- **Metrics Collection**: Pipeline performance tracking

### Stage 3: Pre-deployment Build (PR Only)
- **Docker Build**: Container image creation without registry push
- **Container Security**: Trivy vulnerability scanning
- **Security Gates**: Pipeline fails on HIGH/CRITICAL vulnerabilities
- **Auto-merge**: Successful validation triggers PR merge

### Stage 4: Build & Push (Push Only)
- **Docker Registry**: Versioned images pushed to Docker Hub
- **Image Tagging**: `${sha}-${run_number}` for unique identification
- **Environment Detection**: Determines deployment target from commit message


### Stage 5-7: GitOps Deployments
- **Dev**: Automatic deployment via ArgoCD values file update
- **Staging**: Manual approval + DAST security scanning
- **Production**: Manual approval 

## Security Implementation

### Multi-Layer Security Scanning
- **SAST**: SonarQube for code quality and security issues
- **Container Security**: Trivy for image vulnerabilities
- **Dependency Scanning**: npm audit for package vulnerabilities
- **DAST**: OWASP ZAP for runtime security testing (staging only)

### Security Gates
- Pipeline fails on HIGH/CRITICAL vulnerabilities
- Manual security review for staging and production deployments

## GitOps Deployment Strategy

### ArgoCD Integration
- **Application Sync**: ArgoCD monitors Git repository for changes
- **Helm Charts**: Templated Kubernetes manifests with environment-specific values
- **Automatic Deployment**: Values file updates trigger ArgoCD sync
- **Rollback Capability**: Git-based rollbacks via ArgoCD UI

### Rollback Strategy
- **ArgoCD UI**: One-click rollbacks via GitOps interface
- **Git-based Reversion**: Rollback to any previous commit
- **Health Monitoring**: Application status tracking via ArgoCD


## Observability & Monitoring

### Pipeline Metrics (Prometheus/Grafana)
- **Test Metrics**: Duration, status, environment tracking
- **Build Metrics**: Duration, status, image size
- **Deployment Metrics**: Duration, status per environment
- **ArgoCD Sync Tracking**: GitOps deployment monitoring
- **Security Metrics**: Scan results and compliance tracking

### Notification System
- **Slack Integration**: Real-time deployment notifications
- **Manual Approval Alerts**: Production deployment requests
- **Failure Notifications**: Pipeline and deployment failures

## Tools & Technologies

### Core Pipeline
- **GitHub Actions**: CI/CD workflow orchestration
- **ArgoCD**: GitOps continuous deployment
- **Argo Rollouts**: Advanced deployment strategies
- **Docker**: Containerization and artifact management

### Security Tools
- **SonarQube**: Static Application Security Testing (SAST)
- **Trivy**: Container vulnerability scanning
- **OWASP ZAP**: Dynamic Application Security Testing (DAST)
- **npm audit**: Dependency vulnerability scanning

### Infrastructure & Monitoring
- **Helm**: Kubernetes application packaging
- **Kubernetes**: Container orchestration platform
- **Prometheus**: Metrics collection and alerting
- **Grafana**: Observability dashboards
- **Slack**: Team notifications and collaboration

## Repository Structure

```
case-study-1-cicd/
├── .github/workflows/cicd.yml    # GitHub Actions pipeline
├── scripts/validate-branch-name.sh # Branch naming validation
├── helm-chart/                    # Kubernetes application templates
│   ├── Chart.yaml
│   ├── values.yaml
│   └── templates/
│       ├── deployment.yaml        # Kubernetes deployment
│       ├── service.yaml          # Kubernetes service
│       └── _helpers.tpl          # Helm template helpers
└── argocd/                       # GitOps configuration
    ├── dev/
    │   ├── application.yaml      # ArgoCD application definition
    │   └── dev-values.yaml       # Environment-specific values
    ├── staging/
    │   ├── application.yaml
    │   └── staging-values.yaml
    └── production/
        ├── application.yaml
        └── production-values.yaml
```
