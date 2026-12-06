# KAN-26 – Nutanix High Availability and Replication

## 1. Objective

Analyze Nutanix infrastructure resilience, distributed storage replication, virtual machine availability and disaster recovery principles.

## 2. Replication Factor

| Feature | RF2 | RF3 |
|---|---|---|
| Data copies | 2 | 3 |
| Typical minimum cluster size | 3 nodes | 5 nodes |
| Designed failure tolerance | 1 | 2 |
| Storage efficiency | Approximately 50% | Approximately 33% |

Failure tolerance depends on cluster health, failure domains, configuration and available resources.

## 3. Cluster Quorum

Quorum prevents inconsistent distributed cluster operations and split-brain scenarios.

A majority-based consensus system with three voting members requires at least two available members.

Nutanix service-specific quorum requirements depend on the cluster architecture and configuration.

## 4. Virtual Machine High Availability

When an AHV host fails:

1. The cluster detects the host failure.
2. HA-enabled virtual machines are restarted on surviving hosts.
3. Distributed storage provides access to available data replicas.
4. Storage redundancy is rebuilt when sufficient resources are available.

VM restart introduces temporary downtime. High availability does not guarantee uninterrupted application availability.

## 5. Live Migration vs. HA

| Live Migration | High Availability |
|---|---|
| Planned workload movement | Recovery from host failure |
| Source host is operational | Source host may be unavailable |
| Minimal workload interruption | VM restart and temporary downtime |

## 6. Failure Scenarios

| Scenario | Expected Behavior |
|---|---|
| Single disk failure | Data remains accessible through healthy replicas |
| Single node failure with RF2 | Cluster can tolerate the failure under healthy conditions |
| Two node failures with RF2 | Data availability is not guaranteed |
| CVM failure | Storage I/O may be redirected to healthy CVMs |
| Site failure | Requires a separate disaster recovery strategy |

## 7. Recovery Objectives

- RPO: Maximum acceptable data loss measured in time.
- RTO: Maximum acceptable service recovery time.

Example:

- RPO: 15 minutes.
- RTO: 60 minutes.

These are illustrative business requirements, not measured recovery results.

## 8. Replication vs. Backup

Replication improves infrastructure availability but does not replace independent backups.

Accidental deletion, logical corruption and ransomware may also affect replicated data.

Production environments should implement independent backups, immutable storage where appropriate and regular restore testing.

## 9. Operational Troubleshooting

- Verify cluster and host health.
- Check CVM availability.
- Analyze storage resilience.
- Verify remaining compute and storage capacity.
- Review Prism alerts and events.
- Validate workload recovery.
- Perform root cause analysis.

## 10. Production Best Practices

- Maintain sufficient failover capacity.
- Monitor replication and cluster resilience.
- Implement redundant networking.
- Define workload-specific RPO and RTO.
- Perform regular failover and restore tests.
- Maintain documented incident response procedures.

## 11. Validation

Conceptual architecture and failure analysis only.

No live Nutanix cluster is available. Failover behavior, recovery times and replication scenarios have not been experimentally validated.
