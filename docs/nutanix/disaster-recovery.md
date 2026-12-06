# KAN-31 – Nutanix Troubleshooting and Disaster Recovery

## 1. Objective

Define operational troubleshooting, incident response and disaster recovery procedures for Nutanix infrastructure and Kubernetes workloads.

## 2. Incident Management Workflow

```mermaid
flowchart TD
    A[Alert Detection] --> B[Incident Assessment]
    B --> C[Identify Affected Layer]
    C --> D[Collect Logs and Metrics]
    D --> E[Mitigate Incident]
    E --> F[Validate Recovery]
    F --> G[Root Cause Analysis]
    G --> H[Preventive Actions]
```

## 3. Infrastructure Troubleshooting

| Incident | Investigation |
|---|---|
| AHV host failure | Host health, HA events and remaining capacity |
| CVM failure | CVM connectivity and service status |
| Storage latency | IOPS, latency, capacity and replication |
| Network failure | Physical links, VLANs, OVS and routing |
| VM unavailable | VM state, host health and storage connectivity |
| Prism unavailable | Management services and network connectivity |

## 4. Nutanix Diagnostic Commands

```bash
cluster status
genesis status
ncc health_checks run_all
acli vm.list
ncli host list
```

Command availability and execution requirements depend on the Nutanix version. Health checks should follow supported operational procedures.

## 5. Kubernetes Troubleshooting

```bash
kubectl get nodes
kubectl get pods -A
kubectl get events -A
kubectl get pv
kubectl get pvc -A
kubectl get csidrivers
kubectl get volumeattachments
```

Investigate application logs, pod events, node conditions, network connectivity and storage availability.

## 6. Disaster Recovery Scenarios

| Scenario | Recovery Strategy |
|---|---|
| Single node failure | Infrastructure HA and available replicas |
| Disk failure | Distributed storage recovery |
| Kubernetes node failure | Workload rescheduling |
| Application corruption | Application or database restoration |
| Accidental deletion | Independent backup restoration |
| Site failure | Recovery at a separate location |
| Ransomware | Isolated and immutable backups where supported |

## 7. Recovery Objectives

Illustrative recovery targets:

| Workload | RPO | RTO |
|---|---|---|
| Critical database | 5 minutes | 30 minutes |
| Business application | 15 minutes | 60 minutes |
| Development environment | 24 hours | 8 hours |

Actual targets must be agreed with business stakeholders and validated through recovery exercises.

## 8. Backup Strategy

- Follow the 3-2-1 backup principle.
- Maintain independent backup copies.
- Encrypt backup data.
- Use immutable storage where appropriate.
- Define retention policies.
- Restrict backup administration permissions.
- Perform regular restore testing.

Replication and snapshots alone do not replace independent backups.

## 9. Recovery Validation

- Verify infrastructure health.
- Verify storage availability.
- Confirm Kubernetes node readiness.
- Validate application health endpoints.
- Verify database integrity.
- Confirm network connectivity.
- Measure actual recovery time.
- Document data loss and recovery results.

## 10. Post-Incident Review

Each significant incident should document:

- Incident summary.
- Business impact.
- Incident timeline.
- Root cause.
- Mitigation actions.
- Recovery results.
- Preventive actions.
- Responsible owners.

## 11. Production Best Practices

- Centralized monitoring and alerting.
- Documented operational runbooks.
- Regular disaster recovery exercises.
- Capacity planning.
- Automated configuration management.
- Controlled infrastructure upgrades.
- Continuous improvement through incident reviews.

## 12. Validation

Conceptual troubleshooting and disaster recovery design only.

No live Nutanix failure injection, failover or disaster recovery exercise has been performed. Recovery objectives are illustrative rather than measured results.
