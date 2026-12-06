# KAN-28 – Design Nutanix Kubernetes Platform Architecture

## 1. Objective

Design a conceptual enterprise Kubernetes platform based on Nutanix Kubernetes Platform (NKP), supporting hybrid cloud workloads and centralized platform operations.

## 2. NKP Overview

Nutanix Kubernetes Platform provides enterprise Kubernetes deployment, lifecycle management and centralized operations across supported infrastructure environments.

Key capabilities:

- Kubernetes cluster provisioning
- Cluster lifecycle management
- Multi-cluster management
- Declarative infrastructure management
- Platform security
- Observability
- Hybrid cloud integration

## 3. Architecture Components
git add docs/nutanix/README.md
git add docs/nutanix/nkp-architecture.md

pre-commit run --all-files

git add docs/nutanix/README.md
git add docs/nutanix/nkp-architecture.md

git diff --cached --check
git diff --cached --stat
git status -sb

| Component | Responsibility |
|---|---|
| Nutanix AHV | Virtualization infrastructure |
| Nutanix AOS | Distributed storage |
| NKP Management Cluster | Centralized cluster lifecycle management |
| Workload Cluster | Application execution |
| Cluster API | Declarative Kubernetes cluster lifecycle |
| CSI | Persistent storage integration |
| CNI | Kubernetes networking |
| GitOps | Declarative application delivery |

## 4. Management Cluster vs. Workload Cluster

### Management Cluster

- Kubernetes cluster provisioning.
- Cluster configuration management.
- Cluster upgrades and lifecycle operations.
- Centralized platform administration.

### Workload Cluster

- Application deployment.
- Container execution.
- Application networking.
- Persistent storage consumption.
- Application scaling and monitoring.

## 5. Cluster API

Cluster API (CAPI) provides declarative APIs for Kubernetes cluster lifecycle management.

Key resources:

- Cluster
- Machine
- MachineDeployment
- Infrastructure provider resources
- Control plane provider resources

Cluster API controllers reconcile the desired infrastructure state with the actual state.

## 6. Architecture Diagram

```mermaid
flowchart TD
    G[Git Repository] --> CI[CI Pipeline]
    CI --> CD[GitOps - Argo CD]

    M[NKP Management Cluster] --> CAPI[Cluster API]
    CAPI --> W1[Workload Cluster 1]
    CAPI --> W2[Workload Cluster 2]

    CD --> W1
    CD --> W2

    W1 --> CSI[Nutanix CSI]
    W2 --> CSI

    CSI --> AOS[Nutanix AOS]

    W1 --> AHV[Nutanix AHV]
    W2 --> AHV

    W1 --> OBS[Central Observability]
    W2 --> OBS
```

Argo CD and centralized observability represent proposed platform integrations.

## 7. Platform Comparison

| Capability | NKP | OpenShift | AWS EKS |
|---|---|---|---|
| Provider | Nutanix | Red Hat | AWS |
| Kubernetes | Enterprise Kubernetes | Enterprise Kubernetes | Managed Kubernetes |
| Infrastructure | Supported private and public cloud environments | Supported on-premises and cloud environments | AWS |
| Lifecycle | NKP / Cluster API | OpenShift Operators and lifecycle tooling | AWS-managed control plane |
| Storage | Nutanix CSI and supported drivers | CSI | EBS / EFS CSI |
| GitOps | Supported integrations | OpenShift GitOps | Argo CD / Flux integrations |
| Monitoring | Platform observability capabilities | Integrated monitoring | CloudWatch / Prometheus integrations |

## 8. Security Architecture

- Kubernetes RBAC.
- OIDC-based authentication.
- NetworkPolicies.
- Pod Security Standards.
- Container image vulnerability scanning.
- Secrets management.
- Admission control policies.
- Audit logging.

## 9. Observability

Proposed platform stack:

- Prometheus – Metrics collection.
- Grafana – Visualization.
- Alertmanager – Alert management.
- Loki – Centralized logging.
- OpenTelemetry – Telemetry collection.

## 10. Hybrid Cloud Strategy

The proposed platform architecture combines:

- Nutanix NKP for private cloud Kubernetes workloads.
- OpenShift for enterprise application platforms.
- AWS EKS for public cloud Kubernetes workloads.
- Terraform for infrastructure automation.
- Argo CD for declarative application delivery.
- Centralized monitoring and security policies.

## 11. Production Best Practices

- Highly available control plane.
- Separate management and workload responsibilities.
- Declarative cluster configuration.
- Automated infrastructure provisioning.
- Centralized identity management.
- Independent backups and restore testing.
- Controlled Kubernetes upgrades.
- Capacity planning and continuous monitoring.

## 12. Validation

Conceptual architecture design only.

No live NKP environment is currently available. Cluster provisioning, lifecycle operations and infrastructure integrations have not been experimentally validated.

## 13. Related Jira Issues

- KAN-23 – Nutanix Infrastructure Foundation
- KAN-24 – Design Nutanix HCI Architecture
- KAN-25 – Analyze AHV, AOS, CVM and Prism
- KAN-26 – Analyze High Availability and Replication
- KAN-27 – Design Nutanix Networking and Storage
- KAN-28 – Design NKP Architecture
