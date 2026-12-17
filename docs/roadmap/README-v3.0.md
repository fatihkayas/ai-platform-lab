# AI Platform Lab

> Enterprise Hybrid Cloud, Platform Engineering, DevSecOps, Infrastructure Automation and AI Engineering

## 1. Project Overview

AI Platform Lab is a hands-on engineering project designed to build, secure, automate and operate a modern hybrid-cloud platform.

The project combines private-cloud infrastructure, public-cloud services, Kubernetes platforms, secure software delivery, database engineering, observability and AI workloads.

The primary objective is to develop and demonstrate senior-level Platform Engineering and DevOps capabilities through reproducible implementations, architecture decisions, automated validation and operational evidence.

## 2. Engineering Objectives

- Enterprise hybrid-cloud architecture
- Infrastructure as Code
- Kubernetes and OpenShift administration
- Nutanix private-cloud engineering
- AWS and Azure infrastructure automation
- Secure CI/CD pipelines
- Multi-cluster GitOps
- Database and event-streaming infrastructure
- Identity and secrets management
- Observability and Site Reliability Engineering
- Backup and disaster recovery
- AI inference, RAG and intelligent automation
- MLOps and LLMOps
- Internal Developer Platforms

## 3. Target Architecture

```mermaid
flowchart TD
    DEV[Platform Engineer] --> GIT[GitHub]
    DEV --> JIRA[Jira and Confluence]

    GIT --> CI[CI/CD Pipeline]
    CI --> SEC[Security and Quality Gates]
    SEC --> REG[Container Registry]

    GIT --> IAC[Terraform and Bicep]
    IAC --> AWS[AWS Cloud]
    IAC --> AZURE[Azure Cloud]
    IAC --> NUTANIX[Nutanix Private Cloud]

    AWS --> EKS[Amazon EKS]
    AZURE --> AKS[Azure AKS]
    AZURE --> AVS[Azure VMware Solution]
    NUTANIX --> NKP[Nutanix Kubernetes Platform]

    GIT --> GITOPS[Argo CD and Flux CD]

    GITOPS --> OCP[OpenShift]
    GITOPS --> EKS
    GITOPS --> AKS
    GITOPS --> NKP

    REG --> OCP
    REG --> EKS
    REG --> AKS
    REG --> NKP

    OCP --> APP[Application Workloads]
    EKS --> APP
    AKS --> APP
    NKP --> APP

    APP --> DB[Database Services]
    APP --> KAFKA[Event Streaming]
    APP --> AI[AI Platform]

    AI --> RAG[RAG and Vector Search]
    AI --> AGENT[LangGraph DevOps Assistant]
    AI --> ML[MLOps and LLMOps]

    APP --> OBS[Observability and SRE]
    APP --> DR[Backup and Disaster Recovery]
```

This diagram represents the target architecture. Individual components are implemented incrementally according to the project roadmap.

## 4. Technology Stack

| Domain | Technologies |
|---|---|
| Container Orchestration | Kubernetes, OpenShift, EKS, AKS, NKP |
| Private Cloud | Nutanix AHV, AOS, CVM, Prism |
| Virtualization | AHV, VMware, AVS |
| Public Cloud | AWS, Microsoft Azure |
| Infrastructure as Code | Terraform, Bicep |
| Configuration Management | Ansible |
| Containers | Docker, Podman, OCI |
| Package Management | Helm, Kustomize |
| GitOps | Argo CD, Flux CD |
| CI/CD | GitHub Actions, GitLab CI, Jenkins |
| Code Quality | SonarQube, Semgrep |
| Security Scanning | Gitleaks, Trivy, Checkov |
| Supply Chain Security | Syft, Cosign, SBOM, Kyverno |
| Identity | Keycloak, OIDC, AWS IAM, Entra ID |
| Secrets | Vault, External Secrets Operator |
| Certificates | cert-manager, ACME |
| Databases | PostgreSQL, RDS, Aurora, Azure PostgreSQL, Nutanix NDB |
| Database Operators | CloudNativePG |
| Event Streaming | Kafka, Redpanda |
| Monitoring | Prometheus, Grafana, Alertmanager |
| Logging | Loki, ELK, OpenSearch |
| Tracing | OpenTelemetry, Tempo |
| Backup | Velero, OADP, AWS Backup, Azure Backup |
| AI Inference | Ollama, vLLM, KServe |
| Vector Databases | Qdrant, pgvector |
| AI Frameworks | LangChain, LangGraph |
| MLOps | MLflow, Kubeflow |
| LLMOps | Langfuse |
| Developer Platform | Backstage |
| Project Management | Jira, Confluence |
| Documentation | Markdown, Mermaid, SVG, ADR |

The technology stack includes both implemented and planned technologies.

## 5. Current Implementation Status

| Workstream | Engineering Status |
|---|---|
| Repository Governance | Core implementation completed |
| OpenShift CRC | Historical lab validation completed |
| OpenShift Developer Sandbox | Connected and assessed |
| Sandbox Workload Migration | Pending |
| Nutanix Architecture | Design completed |
| Nutanix Hands-on | Pending environment access |
| AWS CLI Authentication | Validated |
| Terraform VPC Module | Plan validated |
| AWS Infrastructure Deployment | Pending |
| Advanced DevSecOps | Planned |
| Azure and AVS | Planned |
| Database Engineering | Planned |
| Kafka Infrastructure | Planned |
| Observability Platform | Planned |
| AI Platform | Planned |
| MLOps and LLMOps | Planned |

Detailed implementation priorities are maintained in the central [Engineering Roadmap](ROADMAP.md).

## 6. OpenShift Environment

The project initially used a local CRC environment. Following workstation instability, a remote Red Hat OpenShift Developer Sandbox was selected for namespace-level workloads.

### Validated Sandbox Configuration

| Resource | Configuration |
|---|---|
| OpenShift Server | 4.22.22 |
| Kubernetes | v1.35.9 |
| Namespace | fatihyasarm-dev |
| CPU Requests Quota | 3 vCPU |
| CPU Limits Quota | 30 vCPU |
| Memory Quota | 30 GiB |
| Persistent Storage Quota | 80 GiB |
| PVC Count | 10 |
| Default StorageClass | gp3 |
| Shared StorageClass | efs-sc |
| GPU Quota | 0 |
| Cluster Administration | Restricted |

Resource quotas do not represent dedicated infrastructure capacity.

Historical CRC configuration is retained for reproducibility and technical reference.

## 7. AWS Infrastructure

The AWS workstream implements modular, secure and cost-controlled infrastructure using Terraform.

### Current Network Design

| Component | Configuration |
|---|---|
| Region | eu-central-1 |
| VPC CIDR | 10.20.0.0/16 |
| Availability Zones | eu-central-1a, eu-central-1b |
| Public Subnet A | 10.20.1.0/24 |
| Public Subnet B | 10.20.2.0/24 |
| Private Subnet A | 10.20.11.0/24 |
| Private Subnet B | 10.20.12.0/24 |
| NAT Gateway | Not configured |
| Terraform Plan | 12 add, 0 change, 0 destroy |

The Terraform plan has been validated. Infrastructure deployment has not been confirmed.

### Planned AWS Services

- IAM and OIDC federation
- S3 remote state and locking
- EC2 and Ansible
- Amazon ECR
- Amazon EKS
- Amazon EBS and EFS
- Amazon RDS and Aurora
- CloudWatch
- KMS and Secrets Manager
- AWS Backup

## 8. Nutanix Private Cloud

The Nutanix workstream covers architecture, infrastructure administration, automation and Kubernetes integration.

### Architecture

```mermaid
flowchart TD
    PRISM[Prism Management] --> AHV[AHV Cluster]
    TF[Terraform] --> PRISM
    AHV --> VM[Workload Virtual Machines]
    AHV --> CVM[Controller Virtual Machines]
    CVM --> AOS[AOS Distributed Storage]
    AOS --> DISK[Physical Storage]
    VM --> NKP[Nutanix Kubernetes Platform]
    NKP --> CSI[Nutanix CSI]
    CSI --> AOS
    GIT[Git Repository] --> FLUX[Flux CD]
    FLUX --> NKP
```

### Scope

- Hyperconverged infrastructure
- AHV hypervisor
- AOS distributed storage
- Controller Virtual Machines
- Prism Element and Prism Central
- Replication and high availability
- Networking and microsegmentation
- Linux virtual machine provisioning
- Terraform and Ansible automation
- Nutanix Kubernetes Platform
- Cluster API and CSI
- Nutanix Database Services
- Hybrid cloud and disaster recovery

Architecture documentation is complete within the existing design scope. Practical infrastructure validation remains pending.

## 9. Secure Software Delivery

```mermaid
flowchart LR
    A[Source Code] --> B[Pre-commit]
    B --> C[Tests and SAST]
    C --> D[IaC Validation]
    D --> E[Container Build]
    E --> F[Vulnerability Scan]
    F --> G[SBOM and Signing]
    G --> H[Registry]
    H --> I[GitOps]
    I --> J[Deployment Tests]
    J --> K[Observability]
```

The target delivery pipeline includes:

- Secret detection
- Unit and integration testing
- Static application security testing
- Infrastructure security scanning
- Container vulnerability scanning
- Software Bill of Materials
- Artifact signing
- Deployment approval gates
- Runtime security
- Automated rollback and recovery procedures

## 10. AI Platform

The AI workstream focuses on deploying and operating AI services using platform engineering practices.

```mermaid
flowchart TD
    USER[Engineer] --> API[FastAPI]
    API --> AGENT[LangGraph Supervisor]
    AGENT --> RAG[RAG Pipeline]
    RAG --> VECTOR[Qdrant or pgvector]
    RAG --> LLM[Model Inference]
    AGENT --> K8S[Kubernetes Diagnostics]
    AGENT --> TF[Terraform Analysis]
    AGENT --> LOG[Log Analysis]
    AGENT --> SEC[Security Analysis]
    AGENT --> APPROVAL[Human Approval]
    APPROVAL --> ACTION[Authorized Operations]
    API --> OBS[LLMOps and Observability]
```

AI agents use read-only diagnostic permissions by default. Infrastructure modifications require explicit authorization.

## 11. Repository Structure

```text
ai-platform-lab/
Ôö£ÔöÇÔöÇ README.md
Ôö£ÔöÇÔöÇ ROADMAP.md
Ôö£ÔöÇÔöÇ .github/
Ôöé   ÔööÔöÇÔöÇ workflows/
Ôö£ÔöÇÔöÇ apps/
Ôö£ÔöÇÔöÇ clusters/
Ôöé   Ôö£ÔöÇÔöÇ crc/
Ôöé   Ôö£ÔöÇÔöÇ sandbox/
Ôöé   Ôö£ÔöÇÔöÇ eks/
Ôöé   Ôö£ÔöÇÔöÇ aks/
Ôöé   ÔööÔöÇÔöÇ nkp/
Ôö£ÔöÇÔöÇ infrastructure/
Ôöé   Ôö£ÔöÇÔöÇ terraform/
Ôöé   Ôöé   Ôö£ÔöÇÔöÇ aws/
Ôöé   Ôöé   Ôö£ÔöÇÔöÇ azure/
Ôöé   Ôöé   ÔööÔöÇÔöÇ nutanix/
Ôöé   Ôö£ÔöÇÔöÇ bicep/
Ôöé   ÔööÔöÇÔöÇ ansible/
Ôö£ÔöÇÔöÇ platform/
Ôöé   Ôö£ÔöÇÔöÇ gitops/
Ôöé   Ôö£ÔöÇÔöÇ security/
Ôöé   Ôö£ÔöÇÔöÇ identity/
Ôöé   Ôö£ÔöÇÔöÇ secrets/
Ôöé   Ôö£ÔöÇÔöÇ databases/
Ôöé   Ôö£ÔöÇÔöÇ kafka/
Ôöé   Ôö£ÔöÇÔöÇ monitoring/
Ôöé   ÔööÔöÇÔöÇ backup/
Ôö£ÔöÇÔöÇ ai/
Ôöé   Ôö£ÔöÇÔöÇ inference/
Ôöé   Ôö£ÔöÇÔöÇ rag/
Ôöé   Ôö£ÔöÇÔöÇ agents/
Ôöé   Ôö£ÔöÇÔöÇ mlops/
Ôöé   ÔööÔöÇÔöÇ llmops/
Ôö£ÔöÇÔöÇ tests/
Ôö£ÔöÇÔöÇ docs/
Ôöé   Ôö£ÔöÇÔöÇ architecture/
Ôöé   Ôö£ÔöÇÔöÇ adr/
Ôöé   Ôö£ÔöÇÔöÇ aws/
Ôöé   Ôö£ÔöÇÔöÇ nutanix/
Ôöé   Ôö£ÔöÇÔöÇ openshift/
Ôöé   Ôö£ÔöÇÔöÇ azure/
Ôöé   Ôö£ÔöÇÔöÇ security/
Ôöé   Ôö£ÔöÇÔöÇ databases/
Ôöé   Ôö£ÔöÇÔöÇ ai/
Ôöé   Ôö£ÔöÇÔöÇ runbooks/
Ôöé   ÔööÔöÇÔöÇ interview/
Ôö£ÔöÇÔöÇ scripts/
Ôö£ÔöÇÔöÇ .gitignore
Ôö£ÔöÇÔöÇ .pre-commit-config.yaml
ÔööÔöÇÔöÇ Makefile
```

This is the target repository structure. Directories are introduced incrementally.

## 12. Getting Started

### Prerequisites

Install the tools required for the selected workstream:

- Git
- Visual Studio Code
- Python and pre-commit
- OpenShift CLI
- Kubernetes CLI
- Terraform
- AWS CLI
- Azure CLI
- Helm
- Ansible-compatible execution environment

### Clone Repository

```bash
git clone https://github.com/fatihkayas/ai-platform-lab.git
cd ai-platform-lab
```

### Repository Validation

```bash
pre-commit install
pre-commit run --all-files
```

### OpenShift Validation

```bash
oc whoami
oc version
oc project
oc get pods
oc get resourcequota
```

### AWS Validation

```bash
aws sts get-caller-identity
aws configure list
terraform version
```

### Terraform Validation

```bash
cd infrastructure/terraform/aws
terraform init
terraform fmt -check -recursive
terraform validate
terraform plan
```

Do not execute Terraform apply before reviewing permissions, costs, state configuration and the proposed infrastructure changes.

## 13. Engineering Workflow

```mermaid
flowchart TD
    A[Jira Backlog] --> B[Acceptance Criteria]
    B --> C[Daily Scrum]
    C --> D[Architecture Review]
    D --> E[Feature Branch]
    E --> F[Implementation]
    F --> G[Automated Tests]
    G --> H[Documentation]
    H --> I[Code Review]
    I --> J[Pull Request]
    J --> K[CI Validation]
    K --> L[Merge]
    L --> M[Main Synchronization]
    M --> N[Confluence Evidence]
    N --> O[Jira Closure]
```

### Git Strategy

- Maintain a stable main branch.
- Use feature branches.
- Group related tasks into reviewed pull requests.
- Use Conventional Commits.
- Preserve unrelated working-tree changes.
- Require successful CI validation before merge.

## 14. Project Management

| System | Responsibility |
|---|---|
| GitHub | Source code and version-controlled documentation |
| Jira Backlog | Task refinement and prioritization |
| Jira Timeline | Epic and milestone planning |
| Jira Board | Daily engineering execution |
| Confluence | Architecture, decisions and implementation evidence |
| README.md | Project overview and onboarding |
| ROADMAP.md | Central engineering roadmap |

### Existing Jira Epics

| Epic | Scope |
|---|---|
| KAN-1 | Repository Governance |
| KAN-2 | OpenShift Foundation |
| KAN-23 | Nutanix Architecture Foundation |
| KAN-32 | AWS Infrastructure and Terraform |

Additional Epics are created during backlog refinement.

## 15. Security Guardrails

- Never commit credentials, tokens or private keys.
- Use least-privilege access.
- Prefer short-lived credentials and workload identity.
- Protect Terraform state.
- Scan code, infrastructure and container images.
- Encrypt sensitive data.
- Validate authorization boundaries.
- Require human approval for destructive operations.
- Record security exceptions and known limitations.

## 16. Cost Management

- AWS budget alert target: USD 10.
- Review estimated infrastructure costs before deployment.
- Avoid unnecessary NAT Gateways.
- Avoid idle managed Kubernetes clusters.
- Avoid unapproved GPU infrastructure.
- Do not provision AVS or NC2 without explicit approval.
- Tag temporary resources.
- Destroy temporary infrastructure after validation.
- Verify that chargeable resources have been removed.

Budget alerts are notifications, not hard spending limits.

## 17. Definition of Done

- [ ] Jira acceptance criteria satisfied
- [ ] Architecture and security reviewed
- [ ] Implementation reproducible
- [ ] Automated validation successful
- [ ] Security checks completed
- [ ] Technical documentation updated
- [ ] Pull request reviewed
- [ ] CI checks passed
- [ ] Changes merged into main
- [ ] Local main synchronized
- [ ] Confluence evidence published
- [ ] Jira task closed
- [ ] Known limitations documented

## 18. Documentation

- [Central Engineering Roadmap](ROADMAP.md)
- [Architecture Documentation](docs/architecture/)
- [Architecture Decision Records](docs/adr/)
- [AWS Engineering](docs/aws/)
- [Nutanix Engineering](docs/nutanix/)
- [OpenShift Engineering](docs/openshift/)
- [Azure Engineering](docs/azure/)
- [Security Engineering](docs/security/)
- [Database Engineering](docs/databases/)
- [AI Engineering](docs/ai/)

## 19. Project Limitations

This repository is an engineering learning and validation environment.

Production readiness is not assumed. Implementation status, architecture-only evaluations, resource restrictions and unvalidated capabilities must be documented explicitly.

## 20. Author

Mehmet Fatih Yasar

DevOps and Platform Engineer

Focus areas: Kubernetes, OpenShift, Hybrid Cloud, Infrastructure as Code, DevSecOps, Nutanix and AI Platform Engineering.

GitHub: https://github.com/fatihkayas

---

Build securely. Automate consistently. Validate continuously. Document engineering decisions.
