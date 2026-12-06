# Nutanix Infrastructure Foundation

## Overview

This module establishes the Nutanix infrastructure foundation for the AI Platform Lab, focusing on enterprise virtualization, distributed storage, Kubernetes and hybrid cloud integration.

## Objectives

- Understand Nutanix HCI architecture.
- Analyze AHV, AOS, CVM and Prism.
- Design highly available infrastructure.
- Understand distributed storage and networking.
- Explore Nutanix Kubernetes Platform (NKP).
- Integrate private and public cloud environments.
- Establish backup and disaster recovery strategies.

## Hybrid Cloud Architecture

![Hybrid Cloud Architecture](../architecture/diagrams/hybrid-cloud-aws-avs.svg)

The target architecture combines:

- **Private Cloud:** Nutanix HCI, AHV, OpenShift and NKP.
- **AWS:** VPC, EC2, EKS, EBS, ECR and S3.
- **Azure:** Azure VMware Solution (AVS).
- **Automation:** Terraform, GitHub Actions and Argo CD.
- **Observability:** Prometheus, Grafana and Alertmanager.
- **Resilience:** High availability, backup and disaster recovery.

## Technology Stack

| Technology | Responsibility |
|---|---|
| Nutanix AHV | Virtualization |
| Nutanix AOS | Distributed storage |
| CVM | Storage and cluster services |
| Prism | Infrastructure management |
| NKP | Kubernetes platform management |
| OpenShift | Enterprise Kubernetes |
| AWS EKS | Managed Kubernetes |
| Azure AVS | VMware cloud infrastructure |
| Terraform | Infrastructure as Code |
| Argo CD | GitOps |
| Prometheus | Metrics and monitoring |
| Grafana | Visualization |
| Alertmanager | Alert routing |

## Implementation Roadmap

| Jira | Task |
|---|---|
| KAN-24 | Design Nutanix HCI Architecture |
| KAN-25 | Analyze AHV, AOS, CVM and Prism |
| KAN-26 | Analyze High Availability and Replication |
| KAN-27 | Design Nutanix Networking and Storage |
| KAN-28 | Design NKP Architecture |
| Planned | CSI Integration |
| Planned | Hybrid Cloud Integration with AWS |
| Planned | Troubleshooting and Disaster Recovery |

## Architecture Documentation

- [Nutanix HCI Architecture](./hci-architecture.md)
- [Hybrid Cloud Architecture Diagram](../architecture/diagrams/hybrid-cloud-aws-avs.svg)

## Engineering Principles

- Infrastructure as Code
- GitOps and declarative configuration
- Security by design
- Least-privilege access
- High availability
- Cost optimization
- Version-controlled documentation
- Automated validation

## Validation and Limitations

The current phase focuses on architecture design and technical analysis. Live Nutanix, AWS and AVS deployments have not yet been validated.

## Related Jira Epic

KAN-23 – Nutanix Infrastructure Foundation

- [Nutanix Core Components](./core-components.md)
