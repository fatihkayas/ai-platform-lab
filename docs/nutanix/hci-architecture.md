# Nutanix HCI Architecture

## 1. Overview

Nutanix Hyperconverged Infrastructure (HCI) combines compute, storage and virtualization into a unified software-defined infrastructure.

## 2. Traditional Infrastructure vs. HCI

| Traditional Infrastructure | Nutanix HCI |
|---|---|
| Separate compute and storage | Integrated compute and storage |
| External SAN infrastructure | Distributed storage |
| Separate management systems | Centralized management |
| Independent hardware scaling | Horizontal node-based scaling |

## 3. Core Components

- **AHV:** KVM-based hypervisor responsible for virtual machine execution.
- **AOS:** Distributed storage and data services.
- **CVM:** Controller Virtual Machine running AOS services on each node.
- **Prism Element:** Single-cluster management.
- **Prism Central:** Centralized multi-cluster management.
- **NKP:** Kubernetes platform lifecycle management.

## 4. Hybrid Cloud Architecture

![Hybrid Cloud Architecture](../architecture/diagrams/hybrid-cloud-aws-avs.svg)

The target architecture integrates Nutanix, OpenShift, NKP, AWS EKS and Azure VMware Solution.

## 5. High Availability

- Distributed storage replication.
- Virtual machine restart on surviving nodes.
- Redundant networking.
- Cluster quorum and capacity planning.
- Independent backup and disaster recovery.

## 6. Production Considerations

- Infrastructure automation using Terraform.
- Kubernetes application delivery using Argo CD.
- Monitoring using Prometheus and Grafana.
- Alert management using Alertmanager.
- Least-privilege access and network segmentation.
- Independent backup storage using AWS S3.

## 7. Validation

This document represents a conceptual architecture design. No live Nutanix, AWS or AVS infrastructure has been deployed or validated.

## 8. Related Jira Issues

- KAN-23 – Nutanix Infrastructure Foundation
- KAN-24 – Design Nutanix HCI Architecture
