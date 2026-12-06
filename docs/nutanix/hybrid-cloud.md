# KAN-30 – Hybrid Cloud Integration with AWS

## 1. Objective

Design a hybrid cloud architecture integrating Nutanix private cloud infrastructure with AWS public cloud services.

## 2. Target Architecture

![Hybrid Cloud Architecture](../architecture/diagrams/hybrid-cloud-aws-avs.svg)

The proposed architecture combines private cloud infrastructure, public cloud services and centralized platform automation.

## 3. Infrastructure Comparison

| Capability | Nutanix | AWS |
|---|---|---|
| Compute | AHV virtual machines | EC2 |
| Kubernetes | NKP | EKS |
| Block Storage | Nutanix Volumes | EBS |
| File Storage | Nutanix Files | EFS |
| Object Storage | Nutanix Objects | S3 |
| Network Security | Flow / VLAN | Security Groups / VPC |
| Identity | Enterprise identity integration | IAM |
| Monitoring | Prism | CloudWatch |

These are functional comparisons rather than identical implementations.

## 4. Network Connectivity

Proposed connectivity options:

- AWS Site-to-Site VPN.
- AWS Direct Connect through supported connectivity arrangements.
- AWS Transit Gateway for scalable network connectivity.
- Private subnet architecture.
- Centralized DNS resolution.
- Firewall and routing policies.

## 5. Infrastructure Automation

Terraform manages supported infrastructure resources through declarative configuration.

Design principles:

- Reusable Terraform modules.
- Remote state management.
- State locking.
- Environment isolation.
- Infrastructure security scanning.
- Automated plan validation.
- Controlled deployment approvals.

## 6. GitOps Architecture

```mermaid
flowchart TD
    G[GitHub Repository] --> CI[GitHub Actions]
    CI --> TF[Terraform]
    TF --> N[Nutanix Infrastructure]
    TF --> A[AWS Infrastructure]
    G --> CD[Argo CD]
    CD --> NKP[NKP Cluster]
    CD --> OCP[OpenShift Cluster]
    CD --> EKS[EKS Cluster]
    NKP --> OBS[Central Observability]
    OCP --> OBS
    EKS --> OBS
```

## 7. Security Architecture

- AWS IAM least-privilege policies.
- GitHub Actions OIDC federation.
- Kubernetes RBAC.
- Centralized secrets management.
- Network segmentation.
- TLS encryption.
- Container image scanning.
- Policy-based admission control.

## 8. Observability

Proposed monitoring stack:

- Prometheus.
- Grafana.
- Alertmanager.
- AWS CloudWatch.
- Nutanix Prism.
- Centralized logging.
- OpenTelemetry.

## 9. Backup and Disaster Recovery

- Independent object storage backups.
- Kubernetes application backups.
- Database-native backup mechanisms.
- Encrypted backup storage.
- Defined retention policies.
- Regular restore testing.
- Workload-specific RPO and RTO.

## 10. Cost Management

- AWS Budget alerts.
- Resource tagging.
- Environment-specific cost allocation.
- Right-sizing.
- Automated cleanup of temporary lab resources.
- Infrastructure cost reviews.

The initial AWS lab budget alert threshold is USD 10. Budget alerts do not automatically prevent additional charges.

## 11. Validation

Conceptual hybrid cloud architecture only.

No live Nutanix-to-AWS connectivity, EKS deployment or cross-cloud failover has been validated.
