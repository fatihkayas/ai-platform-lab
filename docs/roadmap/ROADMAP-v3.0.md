# AI Platform Lab ÔÇö Enterprise Engineering Roadmap

> Hybrid Cloud | Platform Engineering | DevSecOps | Infrastructure Automation | AI Engineering

## 1. Document Control

| Attribute | Value |
|---|---|
| Version | 3.0 |
| Updated | 2026-12-06 |
| Author | Mehmet Fatih Yasar |
| Engineering Level | Senior Platform / DevOps Engineer |
| Status | Active Development |
| Project Tracking | Jira |
| Knowledge Base | Confluence |
| Source of Truth | GitHub |
| AWS Budget Alert Target | USD 10 |

## 2. Project Objectives

Build, secure, automate and operate an enterprise-grade hybrid-cloud learning platform covering:

- Private and public cloud infrastructure
- Kubernetes and OpenShift
- Nutanix HCI and NKP
- AWS, Azure and AVS
- Infrastructure as Code
- Secure software supply chain
- Database and event-streaming platforms
- Multi-cluster GitOps
- Observability and SRE
- AI infrastructure, RAG and intelligent automation
- MLOps and LLMOps
- Internal Developer Platforms

All implementation claims must be supported by technical validation and documented evidence.

## 3. Master Roadmap

| Phase | Workstream | Jira Epic | Technical Status |
|---|---|---|---|
| P00 | Repository Governance | KAN-1 | Implemented / Review |
| P01 | OpenShift Foundation | KAN-2 | Migration pending |
| P02 | Nutanix Architecture | KAN-23 | Design completed |
| P03 | AWS and Terraform | KAN-32 | In progress |
| P04 | DevSecOps and Testing | TBD | Partial |
| P05 | Nutanix Hands-on | TBD | Planned |
| P06 | Nutanix Kubernetes Platform | TBD | Planned |
| P07 | Azure, AKS and AVS | TBD | Planned |
| P08 | Hybrid Cloud and GitOps | TBD | Planned |
| P09 | Linux and Ansible | TBD | Planned |
| P10 | Database Engineering | TBD | Planned |
| P11 | Kafka and Event Streaming | TBD | Planned |
| P12 | Identity and Access Management | TBD | Planned |
| P13 | Secrets and Certificates | TBD | Planned |
| P14 | Observability and SRE | TBD | Planned |
| P15 | Backup and Disaster Recovery | TBD | Partial |
| P16 | LLM Infrastructure | TBD | Planned |
| P17 | RAG and Vector Databases | TBD | Planned |
| P18 | LangChain and LangGraph | TBD | Planned |
| P19 | MLOps | TBD | Planned |
| P20 | LLMOps | TBD | Planned |
| P21 | Internal Developer Platform | TBD | Planned |
| P22 | Performance and Chaos Engineering | TBD | Planned |
| P23 | Production Readiness | TBD | Planned |

Technical status is not a substitute for verified Jira workflow status.

## 4. Delivery Architecture

```mermaid
flowchart TD
    A[Repository Governance] --> B[OpenShift Foundation]
    A --> C[AWS Infrastructure]
    A --> D[Nutanix Private Cloud]
    A --> E[Azure Infrastructure]

    C --> F[Amazon EKS]
    D --> G[Nutanix NKP]
    E --> H[Azure AKS and AVS]

    B --> I[Hybrid Cloud Platform]
    F --> I
    G --> I
    H --> I

    I --> J[GitOps and DevSecOps]
    J --> K[Database and Kafka Services]
    J --> L[Identity and Secrets]
    J --> M[Observability and Recovery]

    K --> N[AI Platform]
    L --> N
    M --> N

    N --> O[RAG and LangGraph]
    O --> P[MLOps and LLMOps]
    P --> Q[Internal Developer Platform]
    Q --> R[Production Readiness Assessment]
```

This diagram represents the target architecture and delivery dependencies, not deployed infrastructure.

---

# P00 ÔÇö Repository and Engineering Governance

**Jira Epic:** KAN-1

## Scope

- Repository structure
- Gitignore configuration
- Pre-commit hooks
- Gitleaks
- Commitizen
- Conventional Commits
- GitHub Actions
- Branch protection
- Pull request workflow
- CODEOWNERS
- Dependency management
- Architecture Decision Records
- Jira and Confluence integration

## Current Evidence

- Repository guardrails implemented.
- Pre-commit validation implemented.
- Gitleaks integrated.
- Basic GitHub Actions workflow implemented.
- Feature branch and pull request workflow established.

## Remaining Work

- [ ] Verify branch protection rules.
- [ ] Verify mandatory CI checks.
- [ ] Review CODEOWNERS requirements.
- [ ] Consolidate README and ROADMAP.
- [ ] Verify Jira and Confluence closure evidence.

## Exit Criteria

Repository changes are traceable, reviewed, validated and protected against unauthorized or insecure modifications.

---

# P01 ÔÇö OpenShift Platform Engineering

**Jira Epic:** KAN-2

## Historical CRC Implementation

- [x] OpenShift environment bootstrap
- [x] API connectivity validation
- [x] Project and namespace management
- [x] ServiceAccounts
- [x] Roles and RoleBindings
- [x] Security Context Constraints
- [x] Non-root container execution
- [x] Services and Routes
- [x] TLS termination
- [x] NetworkPolicy configuration
- [x] PersistentVolumeClaims
- [x] OpenShift GitOps
- [x] Argo CD self-healing
- [x] Argo CD pruning
- [x] File-level backup validation

## Developer Sandbox Migration

- [x] Remote authentication
- [x] Namespace permission assessment
- [x] ResourceQuota assessment
- [x] LimitRange assessment
- [x] StorageClass discovery
- [ ] Create migration Jira task.
- [ ] Implement reusable Kustomize bases.
- [ ] Implement Sandbox overlays.
- [ ] Adapt namespace configuration.
- [ ] Validate application deployment.
- [ ] Validate RBAC and SCC.
- [ ] Validate NetworkPolicies.
- [ ] Validate persistent storage.
- [ ] Assess namespace-scoped GitOps.
- [ ] Document platform restrictions.

## Environment

| Resource | Configuration |
|---|---|
| OpenShift | 4.22.22 |
| Kubernetes | v1.35.9 |
| Namespace | fatihyasarm-dev |
| CPU Requests Quota | 3 vCPU |
| CPU Limits Quota | 30 vCPU |
| Memory Quota | 30 GiB |
| Storage Quota | 80 GiB |
| PVC Count | 10 |
| Default StorageClass | gp3 |
| Shared StorageClass | efs-sc |
| GPU Quota | 0 |

## Exit Criteria

Application deployment, networking, security and storage are validated in the remote environment.

Cluster administration requires a separate authorized environment.

---

# P02 ÔÇö Nutanix Architecture Foundation

**Jira Epic:** KAN-23

| Jira | Task | Technical Status |
|---|---|---|
| KAN-24 | Nutanix Architecture | Documented |
| KAN-25 | AHV, AOS, CVM and Prism | Documented |
| KAN-26 | High Availability and Replication | Documented |
| KAN-27 | Networking and Storage | Documented |
| KAN-28 | NKP Architecture | Documented |
| KAN-29 | CSI Integration | Documented |
| KAN-30 | Hybrid Cloud Architecture | Documented |
| KAN-31 | Disaster Recovery | Documented |

## Technical Scope

- Traditional infrastructure versus HCI
- AHV hypervisor
- AOS distributed storage
- Controller Virtual Machines
- Prism Element and Prism Central
- Storage pools and containers
- Replication Factor 2 and 3
- Quorum and failure domains
- High availability
- Live migration
- Virtual networking
- VLANs and microsegmentation
- Nutanix CSI
- NKP
- NC2
- Hybrid cloud and disaster recovery

## Current Evidence

Architecture documentation merged into main through PR #20 and preceding pull requests.

## Remaining Work

- [ ] Verify Confluence publication status.
- [ ] Verify architecture links and diagrams.
- [ ] Reconcile Jira closure evidence.

Architecture completion does not represent hands-on Nutanix infrastructure experience.

---

# P03 ÔÇö AWS Cloud Infrastructure and Terraform

**Jira Epic:** KAN-32

**Current priority: Active**

## Jira Implementation Backlog

| Jira | Task | Technical Status |
|---|---|---|
| KAN-33 | AWS CLI, Terraform and Authentication | Validated |
| KAN-34 | Account Assessment and Cost Guardrails | Partial |
| KAN-35 | IAM and GitHub Actions OIDC | Pending |
| KAN-36 | Terraform Structure and Remote State | Partial |
| KAN-37 | VPC and Network Infrastructure | Plan validated |
| KAN-38 | Terraform CI/CD and Security | Pending |
| KAN-39 | EC2 and Ansible Automation | Pending |
| KAN-40 | ECR and Container Registry | Pending |
| KAN-41 | EKS and Kubernetes Integration | Pending |
| KAN-42 | S3, EBS and EFS | Pending |
| KAN-43 | CloudWatch and Monitoring | Pending |
| KAN-44 | AWS Backup and Disaster Recovery | Pending |
| KAN-45 | Infrastructure Validation and Cleanup | Pending |

## KAN-33 ÔÇö AWS Environment Setup

- [x] Install AWS CLI.
- [x] Install Terraform.
- [x] Configure AWS region.
- [x] Validate AWS authentication.
- [x] Validate STS identity.
- [x] Initialize Terraform provider.
- [ ] Complete documentation and closure evidence.

## KAN-34 ÔÇö Account Assessment and Cost Guardrails

- [x] Initial VPC inventory.
- [ ] Complete AWS resource inventory.
- [ ] Review active services and costs.
- [ ] Configure USD 10 budget notification.
- [ ] Verify budget notification.
- [ ] Review IAM permissions.
- [ ] Establish mandatory resource tags.
- [ ] Document cleanup procedures.

## KAN-35 ÔÇö IAM and GitHub Actions OIDC

- [ ] IAM roles and policies.
- [ ] Least-privilege permissions.
- [ ] GitHub Actions OIDC provider.
- [ ] Repository-specific trust policy.
- [ ] Separate plan and apply permissions.
- [ ] Short-lived credentials.
- [ ] Unauthorized access tests.

## KAN-36 ÔÇö Terraform Foundation

- [x] Provider configuration.
- [x] Version constraints.
- [x] Initial reusable VPC module.
- [ ] Secure S3 remote state.
- [ ] Bucket versioning.
- [ ] State encryption.
- [ ] S3 native state locking.
- [ ] Environment isolation.
- [ ] State recovery procedure.
- [ ] Terraform module validation.

## KAN-37 ÔÇö AWS VPC

### Current Network Design

| Component | Configuration |
|---|---|
| Region | eu-central-1 |
| VPC | 10.20.0.0/16 |
| AZ A | eu-central-1a |
| AZ B | eu-central-1b |
| Public Subnet A | 10.20.1.0/24 |
| Public Subnet B | 10.20.2.0/24 |
| Private Subnet A | 10.20.11.0/24 |
| Private Subnet B | 10.20.12.0/24 |
| NAT Gateway | Not configured |
| Terraform Plan | 12 add, 0 change, 0 destroy |

```mermaid
flowchart TD
    INTERNET[Internet] --> IGW[Internet Gateway]
    IGW --> PUBLIC[Public Route Table]

    subgraph VPC["VPC 10.20.0.0/16"]
        subgraph AZ1["eu-central-1a"]
            P1["Public 10.20.1.0/24"]
            S1["Private 10.20.11.0/24"]
        end
        subgraph AZ2["eu-central-1b"]
            P2["Public 10.20.2.0/24"]
            S2["Private 10.20.12.0/24"]
        end
        PUBLIC --> P1
        PUBLIC --> P2
        PRIVATE[Private Route Table] --> S1
        PRIVATE --> S2
    end
```

- [x] VPC module implementation.
- [x] Public and private subnet design.
- [x] Internet Gateway definition.
- [x] Route table configuration.
- [x] Terraform plan validation.
- [ ] Infrastructure security review.
- [ ] Cost review.
- [ ] Approved Terraform apply.
- [ ] Network validation.
- [ ] Infrastructure cleanup.

Private subnets currently have no configured internet egress.

## KAN-38 ÔÇö Terraform CI/CD

- [ ] Terraform fmt and validate.
- [ ] TFLint.
- [ ] Checkov.
- [ ] Trivy configuration scanning.
- [ ] Automated Terraform plan.
- [ ] Secure plan artifact handling.
- [ ] OIDC authentication.
- [ ] Apply approval gates.
- [ ] Drift detection.

## KAN-39 ÔÇö EC2 and Ansible

- [ ] Linux EC2 instance.
- [ ] Security Groups.
- [ ] IAM instance profile.
- [ ] IMDSv2.
- [ ] EBS root volume.
- [ ] Systems Manager.
- [ ] Ansible inventory.
- [ ] Linux configuration roles.
- [ ] Idempotency validation.
- [ ] Instance monitoring.
- [ ] Cleanup validation.

## KAN-40 ÔÇö ECR

- [ ] Private container repository.
- [ ] Registry authentication.
- [ ] Container image build.
- [ ] Image vulnerability scanning.
- [ ] Immutable image references.
- [ ] Lifecycle policies.
- [ ] Image push and pull validation.

## KAN-41 ÔÇö EKS

- [ ] Cost and architecture assessment.
- [ ] EKS control plane.
- [ ] Managed node groups.
- [ ] VPC CNI.
- [ ] Cluster access management.
- [ ] Workload identity.
- [ ] EBS CSI.
- [ ] EFS CSI.
- [ ] Kubernetes application deployment.
- [ ] GitOps integration.
- [ ] Autoscaling evaluation.
- [ ] Cluster cleanup.

## KAN-42 ÔÇö AWS Storage

- [ ] S3 encryption and versioning.
- [ ] S3 access policies.
- [ ] EBS volume lifecycle.
- [ ] EBS snapshots.
- [ ] EFS file systems.
- [ ] Kubernetes storage integration.
- [ ] PersistentVolumeClaims.
- [ ] Storage recovery testing.

## KAN-43 ÔÇö CloudWatch

- [ ] Infrastructure metrics.
- [ ] Application logs.
- [ ] CloudWatch alarms.
- [ ] Dashboards.
- [ ] Log retention.
- [ ] Alert notifications.
- [ ] Monitoring cost assessment.

## KAN-44 ÔÇö AWS Backup

- [ ] Backup vaults.
- [ ] Backup plans.
- [ ] Retention policies.
- [ ] Encryption.
- [ ] Restore testing.
- [ ] RPO and RTO.
- [ ] Recovery documentation.

## KAN-45 ÔÇö Validation and Cleanup

- [ ] Infrastructure inventory.
- [ ] Security validation.
- [ ] Cost assessment.
- [ ] Approved Terraform destroy.
- [ ] Residual resource verification.
- [ ] Final architecture documentation.
- [ ] Jira and Confluence closure.

## AWS Exit Criteria

Secure, reproducible infrastructure is deployed and validated within approved cost limits. Temporary chargeable resources are removed.

---

# P04 ÔÇö DevSecOps and Automated Testing

## Target Pipeline

```mermaid
flowchart LR
    A[Commit] --> B[Pre-commit]
    B --> C[Unit Tests]
    C --> D[SAST]
    D --> E[IaC Scan]
    E --> F[Image Build]
    F --> G[Trivy]
    G --> H[SBOM]
    H --> I[Cosign]
    I --> J[Registry]
    J --> K[GitOps]
    K --> L[Smoke Tests]
    L --> M[Monitoring]
```

## Implementation Backlog

- [x] Basic GitHub Actions.
- [x] Gitleaks.
- [x] Pre-commit.
- [ ] Unit testing.
- [ ] Integration testing.
- [ ] End-to-end testing.
- [ ] Semgrep SAST.
- [ ] SonarQube quality gates.
- [ ] Trivy image scanning.
- [ ] Checkov infrastructure scanning.
- [ ] Kubeconform.
- [ ] Helm lint.
- [ ] Terraform testing.
- [ ] Syft SBOM.
- [ ] Cosign signing.
- [ ] Kyverno admission policies.
- [ ] Renovate or Dependabot.
- [ ] OWASP ZAP.
- [ ] Falco runtime security.
- [ ] Artifact promotion.
- [ ] Deployment approval gates.
- [ ] Rollback validation.

## Exit Criteria

Security and quality gates are automated. Non-compliant artifacts are rejected according to defined policies.

---

# P05 ÔÇö Nutanix Private Cloud Hands-on

**Priority:** Parallel environment assessment alongside AWS.

## Proposed Jira Epic

Nutanix Private Cloud ÔÇö Hands-on Engineering and Automation.

## Implementation Backlog

| Sequence | Task | Status |
|---|---|---|
| 01 | Lab Environment Assessment | Planned |
| 02 | Community Edition Installation | Planned |
| 03 | AHV, AOS and CVM Validation | Planned |
| 04 | Prism Administration | Planned |
| 05 | Storage and Networking | Planned |
| 06 | Linux VM Provisioning | Planned |
| 07 | Terraform Provider | Planned |
| 08 | Automated VM Provisioning | Planned |
| 09 | Ansible Configuration | Planned |
| 10 | Monitoring and Troubleshooting | Planned |
| 11 | High Availability and Recovery | Planned |
| 12 | Final Infrastructure Validation | Planned |

## Milestone A ÔÇö Environment

- [ ] Assess hardware requirements.
- [ ] Evaluate Nutanix Community Edition.
- [ ] Evaluate authorized remote labs.
- [ ] Verify virtualization compatibility.
- [ ] Review licensing restrictions.
- [ ] Select supported infrastructure.

## Milestone B ÔÇö Administration

- [ ] Install or access Nutanix environment.
- [ ] Validate AHV.
- [ ] Validate CVMs.
- [ ] Review AOS cluster health.
- [ ] Access Prism Element.
- [ ] Evaluate Prism Central.
- [ ] Configure storage containers.
- [ ] Configure virtual networks and VLANs.

## Milestone C ÔÇö Virtual Machines

- [ ] Upload Linux installation image.
- [ ] Create Linux VM.
- [ ] Configure CPU and memory.
- [ ] Configure virtual disks.
- [ ] Validate SSH access.
- [ ] Create VM templates.
- [ ] Validate snapshots.

## Milestone D ÔÇö Automation

- [ ] Configure Nutanix Terraform provider.
- [ ] Protect Prism API credentials.
- [ ] Implement reusable VM modules.
- [ ] Provision VMs with Terraform.
- [ ] Configure Ansible inventories.
- [ ] Implement Linux roles.
- [ ] Validate idempotency.
- [ ] Implement security hardening.

## Milestone E ÔÇö Operations

- [ ] Infrastructure health monitoring.
- [ ] CPU and memory analysis.
- [ ] Storage capacity analysis.
- [ ] Network troubleshooting.
- [ ] Alert and event analysis.
- [ ] Authorized failure testing.
- [ ] Recovery validation.
- [ ] Operational runbooks.

## Exit Criteria

Linux virtual machines are provisioned and configured reproducibly on authorized Nutanix infrastructure.

High availability claims require a suitable multi-node environment.

---

# P06 ÔÇö Nutanix Kubernetes Platform

## Implementation Backlog

- [ ] NKP architecture and prerequisites.
- [ ] Management cluster.
- [ ] Workload clusters.
- [ ] Cluster API.
- [ ] MachineDeployments.
- [ ] Infrastructure providers.
- [ ] Kubernetes lifecycle management.
- [ ] CNI networking.
- [ ] Nutanix CSI.
- [ ] Persistent workloads.
- [ ] Flux CD.
- [ ] GitOps reconciliation.
- [ ] Cluster upgrades.
- [ ] Monitoring and logging.
- [ ] Backup and restore.
- [ ] Multi-cluster administration.

## Exit Criteria

Kubernetes provisioning, application deployment, persistent storage and lifecycle operations are validated where authorized infrastructure is available.

---

# P07 ÔÇö Azure, AKS and AVS

## Azure Foundation

- [ ] Azure CLI and subscription assessment.
- [ ] Budget and cost controls.
- [ ] Resource Groups.
- [ ] Microsoft Entra ID.
- [ ] Azure RBAC.
- [ ] Managed Identities.
- [ ] Virtual Networks.
- [ ] Subnets and NSGs.
- [ ] Private Endpoints.
- [ ] Azure DNS.
- [ ] Azure Virtual Machines.
- [ ] Managed Disks.
- [ ] Azure Storage.
- [ ] Azure Container Registry.
- [ ] Azure Key Vault.

## Infrastructure as Code

- [ ] Terraform AzureRM provider.
- [ ] Terraform modules.
- [ ] Azure Storage remote state.
- [ ] Bicep modules.
- [ ] Environment configuration.
- [ ] GitHub Actions OIDC.
- [ ] Automated validation.

Terraform and Bicep must not manage the same resources independently.

## AKS

- [ ] System and user node pools.
- [ ] Azure CNI.
- [ ] Workload Identity.
- [ ] ACR integration.
- [ ] Azure Disk CSI.
- [ ] Azure Files CSI.
- [ ] Ingress.
- [ ] Autoscaling.
- [ ] Azure Monitor.
- [ ] GitOps.
- [ ] Cleanup.

## Azure VMware Solution

- [ ] VMware vSphere.
- [ ] ESXi.
- [ ] vCenter.
- [ ] vSAN.
- [ ] NSX.
- [ ] ExpressRoute.
- [ ] VMware HCX.
- [ ] Workload migration.
- [ ] Network extension.
- [ ] Disaster recovery.
- [ ] AVS versus Nutanix NC2.
- [ ] AVS versus native Azure.

## Exit Criteria

Azure infrastructure and AKS workloads are validated within approved budgets. AVS remains architecture-only unless deployment is explicitly authorized.

---

# P08 ÔÇö Hybrid Cloud and Multi-cluster GitOps

- [ ] Hybrid network architecture.
- [ ] Site-to-site VPN.
- [ ] Private connectivity.
- [ ] DNS forwarding.
- [ ] Routing and firewall policies.
- [ ] CIDR overlap prevention.
- [ ] Network segmentation.
- [ ] Argo CD ApplicationSets.
- [ ] Flux reconciliation.
- [ ] Helm and Kustomize.
- [ ] Environment promotion.
- [ ] Multi-cluster policy enforcement.
- [ ] Service mesh evaluation.
- [ ] Cross-cluster observability.
- [ ] Workload portability.

## Exit Criteria

Workloads can be deployed consistently across validated environments. GitOps controller ownership is explicitly separated.

---

# P09 ÔÇö Linux and Ansible Engineering

## Linux Administration

- [ ] Processes and threads.
- [ ] CPU scheduling and load average.
- [ ] Memory management.
- [ ] Swap and OOM Killer.
- [ ] Filesystems and inodes.
- [ ] LVM and disk partitioning.
- [ ] Mount management.
- [ ] Systemd and Journald.
- [ ] SSH and user management.
- [ ] SELinux.
- [ ] TCP/IP and DNS.
- [ ] Firewall configuration.
- [ ] Kernel troubleshooting.
- [ ] Performance analysis.

## Ansible Automation

- [ ] Inventories.
- [ ] Playbooks.
- [ ] Roles.
- [ ] Variables.
- [ ] Jinja2 templates.
- [ ] Handlers.
- [ ] Ansible Vault.
- [ ] Idempotency.
- [ ] Linux hardening.
- [ ] PostgreSQL installation.
- [ ] Monitoring agent installation.
- [ ] Molecule testing.

## Exit Criteria

Linux infrastructure is configured reproducibly through tested and idempotent automation.

---

# P10 ÔÇö Enterprise Database Engineering

## PostgreSQL Fundamentals

- [ ] Linux installation.
- [ ] Database initialization.
- [ ] Users and roles.
- [ ] SQL and transactions.
- [ ] ACID.
- [ ] MVCC.
- [ ] WAL.
- [ ] Indexes.
- [ ] EXPLAIN ANALYZE.
- [ ] Vacuum and Autovacuum.
- [ ] Connection management.
- [ ] TLS.
- [ ] Schema migrations.

## PostgreSQL on Kubernetes

- [ ] StatefulSets.
- [ ] Persistent storage.
- [ ] CloudNativePG Operator.
- [ ] Primary and replicas.
- [ ] Streaming replication.
- [ ] Automated failover.
- [ ] PgBouncer.
- [ ] Database monitoring.
- [ ] Backup and restore.
- [ ] Point-in-Time Recovery.

## AWS Database Services

- [ ] Amazon RDS PostgreSQL.
- [ ] RDS Multi-AZ.
- [ ] Read replicas.
- [ ] Amazon Aurora PostgreSQL.
- [ ] Aurora Serverless evaluation.
- [ ] Parameter Groups.
- [ ] Subnet Groups.
- [ ] Security Groups.
- [ ] KMS encryption.
- [ ] Secrets Manager.
- [ ] Automated backups.
- [ ] Performance monitoring.

## Azure Database Services

- [ ] PostgreSQL Flexible Server.
- [ ] Azure Database for MySQL.
- [ ] Azure SQL Database.
- [ ] Private Endpoints.
- [ ] Entra ID authentication.
- [ ] High availability.
- [ ] Backup and restore.
- [ ] Azure Monitor.

## Nutanix Database Services

- [ ] NDB architecture.
- [ ] Database provisioning.
- [ ] Database lifecycle management.
- [ ] Cloning.
- [ ] Patching.
- [ ] Time Machine concepts.
- [ ] Recovery validation.

## Additional Data Services

- [ ] Redis.
- [ ] DynamoDB.
- [ ] Cosmos DB.
- [ ] Qdrant.
- [ ] pgvector.

## Application Integration

Use PERN Todo or Watch Store as a reference workload.

- [ ] Database connectivity.
- [ ] Schema migrations.
- [ ] Secret injection.
- [ ] Connection pooling.
- [ ] Transaction validation.
- [ ] Performance testing.
- [ ] Backup and restore.

## Exit Criteria

Database deployments are secure, reproducible, observable and recoverable.

---

# P11 ÔÇö Kafka and Event Streaming

- [ ] Kafka brokers.
- [ ] Topics and partitions.
- [ ] Replication.
- [ ] Consumer Groups.
- [ ] Offsets.
- [ ] KRaft.
- [ ] Strimzi Operator.
- [ ] Redpanda.
- [ ] Kafka Connect.
- [ ] Schema Registry.
- [ ] Producers and consumers.
- [ ] Retry strategies.
- [ ] Dead Letter Topics.
- [ ] Idempotency.
- [ ] Delivery semantics.
- [ ] TLS and SASL.
- [ ] Kafka ACLs.
- [ ] Consumer lag monitoring.
- [ ] Event-driven application integration.

## Exit Criteria

Message delivery, authentication, failure handling and consumer lag are validated.

---

# P12 ÔÇö Identity and Access Management

- [ ] Keycloak.
- [ ] OAuth 2.0.
- [ ] OpenID Connect.
- [ ] JWT.
- [ ] Access and refresh tokens.
- [ ] Authorization Code Flow.
- [ ] PKCE.
- [ ] Client Credentials Flow.
- [ ] Kubernetes RBAC.
- [ ] ServiceAccounts.
- [ ] AWS IAM.
- [ ] GitHub Actions OIDC.
- [ ] Microsoft Entra ID.
- [ ] Azure Managed Identities.
- [ ] Workload Identity.
- [ ] Service-to-service authentication.
- [ ] Token rotation.

## Exit Criteria

Identity and authorization boundaries are validated using positive and negative tests.

---

# P13 ÔÇö Secrets and Certificate Management

- [ ] HashiCorp Vault.
- [ ] Kubernetes authentication.
- [ ] Vault policies.
- [ ] Dynamic database credentials.
- [ ] External Secrets Operator.
- [ ] AWS Secrets Manager.
- [ ] Azure Key Vault.
- [ ] Secret rotation.
- [ ] Encryption at rest.
- [ ] KMS integration.
- [ ] cert-manager.
- [ ] ACME.
- [ ] TLS renewal.
- [ ] Certificate expiration alerts.
- [ ] Credential exposure response.

## Exit Criteria

Credentials and certificates are managed securely with validated lifecycle automation.

---

# P14 ÔÇö Observability and SRE

## Monitoring

- [ ] Prometheus.
- [ ] Prometheus Operator.
- [ ] ServiceMonitor.
- [ ] PodMonitor.
- [ ] PrometheusRule.
- [ ] Node Exporter.
- [ ] kube-state-metrics.
- [ ] Grafana.
- [ ] Alertmanager.
- [ ] Recording rules.

## Logging

- [ ] Loki.
- [ ] Grafana Alloy or Fluent Bit.
- [ ] OpenSearch and ELK.
- [ ] Structured application logging.
- [ ] Log retention.

## Distributed Tracing

- [ ] OpenTelemetry.
- [ ] OpenTelemetry Collector.
- [ ] Tempo.
- [ ] Trace correlation.
- [ ] Application instrumentation.

## Site Reliability Engineering

- [ ] SLIs.
- [ ] SLOs.
- [ ] Error budgets.
- [ ] Golden Signals.
- [ ] RED and USE methods.
- [ ] Incident management.
- [ ] Escalation policies.
- [ ] On-call procedures.
- [ ] Root Cause Analysis.
- [ ] Blameless postmortems.
- [ ] Capacity planning.

## Exit Criteria

Platform metrics, logs, traces and alerts provide actionable operational visibility.

---

# P15 ÔÇö Backup and Disaster Recovery

- [x] CRC file-level backup validation.
- [ ] Confirm restore evidence.
- [ ] Kubernetes resource backup.
- [ ] OpenShift OADP.
- [ ] Velero.
- [ ] CSI VolumeSnapshots.
- [ ] PostgreSQL native backup.
- [ ] WAL archiving.
- [ ] Point-in-Time Recovery.
- [ ] AWS Backup.
- [ ] Azure Backup.
- [ ] Nutanix replication.
- [ ] Independent backup storage.
- [ ] Backup encryption.
- [ ] Retention policies.
- [ ] Immutable backup evaluation.
- [ ] Cross-region recovery.
- [ ] RPO and RTO.
- [ ] Restore automation.
- [ ] Disaster recovery exercises.

## Exit Criteria

Backup integrity and restore operations are verified. Recovery time and data loss are measured against defined objectives.

Replication and snapshots alone are not substitutes for independent backups.

---

# P16 ÔÇö LLM Infrastructure and Inference

- [ ] LLM architecture fundamentals.
- [ ] Tokenization.
- [ ] Model formats.
- [ ] Quantization.
- [ ] Ollama.
- [ ] CPU-based inference.
- [ ] vLLM.
- [ ] KServe.
- [ ] GPU scheduling.
- [ ] NVIDIA GPU Operator evaluation.
- [ ] Model storage.
- [ ] Model versioning.
- [ ] Inference API.
- [ ] Resource requests and limits.
- [ ] Health probes.
- [ ] Latency and throughput testing.

## Exit Criteria

A compatible inference service is reproducibly deployed and its resource consumption is measured.

GPU workloads require a separate suitable environment.

---

# P17 ÔÇö RAG and Vector Databases

- [ ] Document ingestion.
- [ ] Text chunking.
- [ ] Embedding models.
- [ ] Qdrant.
- [ ] PostgreSQL pgvector.
- [ ] Semantic search.
- [ ] Hybrid search.
- [ ] Metadata filtering.
- [ ] Reranking.
- [ ] LangChain.
- [ ] FastAPI.
- [ ] Retrieval evaluation.
- [ ] Source attribution.
- [ ] Document access control.

## Knowledge Sources

- Architecture Decision Records
- Kubernetes documentation
- Terraform documentation
- Operational runbooks
- Sanitized incident reports
- Project documentation

## Exit Criteria

RAG responses provide relevant source-backed answers with measured retrieval quality.

---

# P18 ÔÇö LangGraph AI DevOps Assistant

## Target Architecture

```mermaid
flowchart TD
    U[Platform Engineer] --> S[Supervisor Agent]
    S --> K[Kubernetes Agent]
    S --> T[Terraform Agent]
    S --> L[Log Analysis Agent]
    S --> V[Security Agent]

    K --> R[RAG Knowledge Base]
    T --> R
    L --> R
    V --> R

    R --> P[Proposed Resolution]
    P --> H[Human Approval]
    H --> A[Authorized Action]
    A --> E[Audit Evidence]
```

## Implementation

- [ ] LangGraph state management.
- [ ] Supervisor agent.
- [ ] Kubernetes diagnostic agent.
- [ ] Terraform analysis agent.
- [ ] Log analysis agent.
- [ ] Security review agent.
- [ ] RAG integration.
- [ ] Structured tool outputs.
- [ ] Read-only permissions by default.
- [ ] Human approval workflow.
- [ ] Prompt injection protection.
- [ ] Tool authorization.
- [ ] Audit logging.
- [ ] Failure handling.

## Exit Criteria

Agents perform authorized diagnostic tasks. Infrastructure modifications require explicit approval and produce audit evidence.

---

# P19 ÔÇö MLOps

- [ ] MLflow Tracking.
- [ ] Model Registry.
- [ ] Experiment management.
- [ ] Dataset versioning.
- [ ] Training pipelines.
- [ ] Kubeflow evaluation.
- [ ] Model packaging.
- [ ] Model deployment.
- [ ] Model promotion.
- [ ] Model evaluation.
- [ ] Model rollback.
- [ ] Data drift.
- [ ] Model drift.
- [ ] Reproducible experiments.

## Exit Criteria

Experiments and model versions are traceable. Model promotion and rollback are controlled.

---

# P20 ÔÇö LLMOps

- [ ] Langfuse.
- [ ] Prompt versioning.
- [ ] LLM tracing.
- [ ] OpenTelemetry.
- [ ] Token usage monitoring.
- [ ] Cost monitoring.
- [ ] Response latency.
- [ ] Evaluation datasets.
- [ ] Hallucination assessment.
- [ ] Retrieval quality.
- [ ] Prompt regression testing.
- [ ] Model comparison.
- [ ] Sensitive data filtering.
- [ ] Prompt injection testing.
- [ ] Rate limiting.
- [ ] AI service SLOs.

## Exit Criteria

LLM quality, reliability, latency and cost are measurable.

---

# P21 ÔÇö Internal Developer Platform

- [ ] Backstage.
- [ ] Software Catalog.
- [ ] Golden Paths.
- [ ] Application templates.
- [ ] Helm templates.
- [ ] Terraform module catalog.
- [ ] Standard CI/CD templates.
- [ ] Environment provisioning.
- [ ] Developer onboarding.
- [ ] Namespace provisioning.
- [ ] Security defaults.
- [ ] Observability defaults.
- [ ] Service ownership.
- [ ] Documentation integration.
- [ ] Developer experience metrics.

## Exit Criteria

Developers can deploy a sample application through a standardized and secure self-service workflow.

---

# P22 ÔÇö Performance and Chaos Engineering

- [ ] k6.
- [ ] Locust.
- [ ] API load testing.
- [ ] Database benchmarking.
- [ ] Kafka throughput testing.
- [ ] Kubernetes resource profiling.
- [ ] HPA.
- [ ] VPA evaluation.
- [ ] Cluster Autoscaler.
- [ ] KEDA.
- [ ] PodDisruptionBudgets.
- [ ] Pod anti-affinity.
- [ ] Topology spread constraints.
- [ ] Controlled pod termination.
- [ ] Authorized node failure exercises.
- [ ] Network latency simulation.
- [ ] LitmusChaos evaluation.
- [ ] Recovery measurement.

## Exit Criteria

Performance baselines, bottlenecks and recovery behavior are documented through controlled tests.

---

# P23 ÔÇö Production Readiness and Certification

## Engineering Assessment

- [ ] Architecture review.
- [ ] Security review.
- [ ] Threat modeling.
- [ ] Cost review.
- [ ] Capacity assessment.
- [ ] High availability review.
- [ ] Disaster recovery review.
- [ ] Operational readiness.
- [ ] CI/CD review.
- [ ] Documentation review.
- [ ] End-to-end application demonstration.
- [ ] AI platform demonstration.
- [ ] Technical presentation.
- [ ] German and English interview preparation.

## Certification-Oriented Learning

- CKA
- CKS
- Red Hat OpenShift Administration
- Nutanix NCP-CN
- AWS Solutions Architect
- AWS DevOps Engineer
- Azure Administrator
- Azure DevOps Engineer
- Terraform Associate

## Exit Criteria

The final platform demonstration is reproducible and supported by documented engineering evidence. Remaining production limitations are explicitly identified.

---

# 5. Engineering Delivery Workflow

```mermaid
flowchart TD
    A[Jira Backlog] --> B[Task Refinement]
    B --> C[Acceptance Criteria]
    C --> D[Daily Scrum]
    D --> E[Architecture and Security Review]
    E --> F[Feature Branch]
    F --> G[Implementation]
    G --> H[Validation and Testing]
    H --> I[Technical Documentation]
    I --> J[Code Review]
    J --> K[Conventional Commit]
    K --> L[Pull Request]
    L --> M[CI Validation]
    M --> N[Approval and Merge]
    N --> O[Main Synchronization]
    O --> P[Confluence Evidence]
    P --> Q[Jira Done]
```

## Git Strategy

- Maintain a stable main branch.
- Use feature branches.
- Group related tasks into reviewed pull requests.
- Isolate unrelated workstreams.
- Preserve uncommitted changes.
- Use Git Worktree when parallel development is required.
- Require successful CI checks before merge.

# 6. Jira and Confluence Strategy

| Tool | Responsibility |
|---|---|
| Jira Backlog | Task refinement and prioritization |
| Jira Timeline | Epic scheduling and dependencies |
| Jira Board | Daily engineering execution |
| Jira Development | Branch, commit and PR tracking |
| Jira Releases | Engineering milestones |
| Confluence | Architecture and implementation evidence |
| GitHub | Source code and technical documentation |
| README.md | Project overview and onboarding |
| ROADMAP.md | Central engineering roadmap |

New Jira Epics must be created during backlog refinement.

No duplicate Epics or tasks should be created without reviewing the existing backlog.

# 7. Documentation Strategy

Maintain exactly one central README and one central ROADMAP in the repository root.

Technology-specific documentation belongs in dedicated directories:

```text
docs/
Ôö£ÔöÇÔöÇ architecture/
Ôö£ÔöÇÔöÇ adr/
Ôö£ÔöÇÔöÇ openshift/
Ôö£ÔöÇÔöÇ aws/
Ôö£ÔöÇÔöÇ nutanix/
Ôö£ÔöÇÔöÇ azure/
Ôö£ÔöÇÔöÇ security/
Ôö£ÔöÇÔöÇ databases/
Ôö£ÔöÇÔöÇ ai/
Ôö£ÔöÇÔöÇ runbooks/
ÔööÔöÇÔöÇ interview/
```

Technical documents should use descriptive filenames.

Examples:

- vpc-networking.md
- terraform-remote-state.md
- nutanix-ahv-architecture.md
- prism-administration.md
- postgresql-backup-restore.md
- openshift-troubleshooting.md

Avoid duplicate roadmap files and repeated project-level documentation.

## Documentation Requirements

- Executive summary
- Business value
- Architecture
- Technical fundamentals
- Prerequisites
- Implementation
- Security considerations
- Validation evidence
- Troubleshooting
- Production considerations
- Known limitations
- German and English interview questions
- References

Architecture diagrams must be version-controlled using Mermaid or SVG.

# 8. Security and Cost Guardrails

## Security

- Never commit credentials.
- Prefer short-lived credentials.
- Apply least privilege.
- Protect Terraform state.
- Scan infrastructure and container images.
- Use encrypted storage where appropriate.
- Maintain audit evidence.
- Require approval for destructive operations.
- Keep AI agents read-only by default.

## Cost Management

- AWS budget notification target: USD 10.
- Verify budget configuration before deployment.
- Review estimated infrastructure costs.
- Avoid unnecessary NAT Gateways.
- Avoid idle managed Kubernetes clusters.
- Avoid unapproved GPU infrastructure.
- Do not provision AVS or NC2 without approval.
- Tag temporary resources.
- Destroy temporary resources after validation.
- Verify that chargeable resources are removed.

Budget alerts are notifications, not hard spending limits.

# 9. Definition of Done

- [ ] Jira scope defined.
- [ ] Acceptance criteria defined.
- [ ] Architecture reviewed.
- [ ] Security implications reviewed.
- [ ] Implementation reproducible.
- [ ] Positive and negative tests passed.
- [ ] Security validation completed.
- [ ] Documentation updated.
- [ ] Architecture diagrams updated.
- [ ] Code review completed.
- [ ] Conventional commit created.
- [ ] Pull request reviewed.
- [ ] Mandatory CI checks passed.
- [ ] Changes merged into main.
- [ ] Local main synchronized.
- [ ] Confluence evidence published.
- [ ] Jira task closed.
- [ ] Known limitations documented.
- [ ] Interview knowledge consolidated.

# 10. Current Delivery Checkpoint

**Date:** 2026-12-06

## Repository

| Attribute | Value |
|---|---|
| Last Confirmed Main Commit | 45681ea |
| Latest Confirmed Merge | PR #20 |
| Active Branch | feature/KAN-33-34-aws-foundation |
| AWS Working Tree | Uncommitted changes |
| Documentation Consolidation | In progress |

## OpenShift

- Historical CRC implementation completed.
- Local CRC instability identified.
- Developer Sandbox connected.
- Permissions and quotas assessed.
- StorageClasses discovered.
- Workload migration pending.

## Nutanix

- Architecture documentation completed.
- Architecture pull requests merged.
- Hands-on environment not yet available.
- CE, AHV and Prism practical validation pending.
- NKP deployment pending.

## AWS

- AWS CLI authentication validated.
- Terraform provider initialized.
- Reusable VPC module implemented.
- Terraform plan validated.
- Remote state pending.
- OIDC pending.
- Budget notification verification pending.
- Infrastructure apply not confirmed.

# 11. Immediate Execution Priorities

## Priority 1 ÔÇö Repository Consolidation

- [x] Create central README.md.
- [x] Create central ROADMAP.md.
- [ ] Preserve technical documentation.
- [x] Remove redundant documentation after review.
- [ ] Update internal documentation links.
- [ ] Validate repository changes.
- [ ] Complete isolated documentation PR.

## Priority 2 ÔÇö AWS Foundation

- [ ] KAN-34: Account assessment and budget controls.
- [ ] KAN-35: IAM and OIDC.
- [ ] KAN-36: Remote state.
- [ ] KAN-38: Terraform CI/CD.
- [ ] KAN-37: Approved VPC deployment.
- [ ] KAN-39: EC2 and Ansible.
- [ ] KAN-40: ECR.
- [ ] KAN-41: EKS.
- [ ] KAN-42: Storage.
- [ ] KAN-43: Monitoring.
- [ ] KAN-44: Backup.
- [ ] KAN-45: Validation and cleanup.

## Priority 3 ÔÇö Nutanix Hands-on

- [ ] Create or reuse hands-on Jira Epic.
- [ ] Refine implementation backlog.
- [ ] Assess lab environment.
- [ ] Obtain authorized infrastructure access.
- [ ] Validate AHV, AOS and CVM.
- [ ] Perform Prism administration.
- [ ] Provision Linux VM.
- [ ] Automate provisioning with Terraform.
- [ ] Configure Linux using Ansible.
- [ ] Progress towards NKP.

## Priority 4 ÔÇö OpenShift Sandbox

- [ ] Complete environment migration.
- [ ] Deploy application workloads.
- [ ] Validate security and networking.
- [ ] Validate storage.
- [ ] Assess GitOps integration.

## Priority 5 ÔÇö Advanced Platform Engineering

- DevSecOps
- Azure and AVS
- Hybrid Cloud
- Database Engineering
- Kafka
- Observability
- AI Platform
- MLOps and LLMOps
- Internal Developer Platform

---

Build incrementally. Automate consistently. Secure by design. Validate before claiming completion.
