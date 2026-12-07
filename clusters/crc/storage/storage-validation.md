# OpenShift Persistent Storage

## 1. Overview

This component demonstrates declarative persistent storage provisioning and workload data persistence on OpenShift Local (CRC).

The implementation validates dynamic volume provisioning, secure container execution, resource management and data persistence across pod recreation.

**Jira:** KAN-18
**Environment:** OpenShift Local (CRC)
**Namespace:** ai-dev

## 2. Architecture

```mermaid
flowchart TD
    A[Deployment: storage-demo] --> B[Application Pod]
    B --> C[Volume Mount: /data]
    C --> D[PVC: ai-storage-pvc]
    D --> E[PersistentVolume]
    F[Default StorageClass] -->|Dynamic Provisioning| E
    E --> G[CRC HostPath Storage]
```

## 3. Repository Structure

| File | Responsibility |
|---|---|
| pvc.yaml | Persistent storage request |
| deployment.yaml | Secure storage validation workload |
| kustomization.yaml | Declarative resource composition |
| storage-validation.md | Architecture and operational documentation |

## 4. Storage Configuration

| Parameter | Value |
|---|---|
| Requested capacity | 1 Gi |
| Reported PV capacity | 99 Gi |
| Access mode | ReadWriteOnce |
| StorageClass | crc-csi-hostpath-provisioner |
| Provisioner | kubevirt.io.hostpath-provisioner |
| Reclaim policy | Retain |
| Volume binding mode | WaitForFirstConsumer |
| Volume expansion | Disabled |
| Mount path | /data |

The reported volume capacity must not be interpreted as an enforced application storage quota.

The default StorageClass is used to avoid hard-coding environment-specific storage dependencies.

## 5. Security and Resource Management

The workload implements the following security controls:

- Non-root container execution.
- Privilege escalation disabled.
- All Linux capabilities dropped.
- RuntimeDefault seccomp profile.
- Explicit CPU and memory requests and limits.

Resource configuration:

| Resource | Request | Limit |
|---|---|---|
| CPU | 10m | 100m |
| Memory | 32Mi | 64Mi |

These values are intended for a lightweight validation workload and are not production sizing recommendations.

The Recreate deployment strategy avoids overlapping application instances during deployment updates.

## 6. Deployment

Prerequisites:

- Running OpenShift cluster.
- Existing ai-dev namespace.
- Available default StorageClass.
- Authenticated OpenShift CLI.

Execute from the repository root:

```bash
oc kustomize clusters/crc/storage
oc apply -k clusters/crc/storage --dry-run=server
oc apply -k clusters/crc/storage
oc rollout status deployment/storage-demo -n ai-dev
```

## 7. Operational Validation

```bash
oc get storageclass
oc get pvc -n ai-dev
oc get pv
oc get pods -n ai-dev -l app=storage-demo
```

## 8. Persistence Integration Test

Write validation data:

```bash
oc exec -n ai-dev deployment/storage-demo -- sh -c 'echo KAN-18-persistence-test > /data/kan18-validation.txt'
```

Recreate the application pod:

```bash
oc delete pod -n ai-dev -l app=storage-demo
oc wait --for=condition=Ready pod -l app=storage-demo -n ai-dev --timeout=180s
```

Verify persistent data:

```bash
oc exec -n ai-dev deployment/storage-demo -- cat /data/kan18-validation.txt
```

Expected output:

```text
KAN-18-persistence-test
```

### Observed Test Results

| Validation | Result |
|---|---|
| Original pod | storage-demo-74bfdc94fc-dldz4 |
| Replacement pod | storage-demo-74bfdc94fc-k56x4 |
| Replacement pod status | Running, 1/1 Ready |
| Container restarts | 0 |
| PVC status | Bound |
| Data persistence | Passed |

## 9. Troubleshooting Runbook

### PVC remains Pending

Inspect the PVC, StorageClass and cluster events:

```bash
oc describe pvc ai-storage-pvc -n ai-dev
oc get storageclass
oc get events -n ai-dev --sort-by=.lastTimestamp
```

Check provisioner availability, storage capacity and volume binding requirements.

### Pod fails to mount the volume

```bash
oc describe pod -n ai-dev -l app=storage-demo
oc describe pvc ai-storage-pvc -n ai-dev
oc get pv
```

Investigate volume attachment, scheduling constraints and storage backend availability.

### Permission denied

```bash
oc exec -n ai-dev deployment/storage-demo -- id
oc exec -n ai-dev deployment/storage-demo -- ls -ld /data
```

Investigate filesystem ownership, SCC restrictions and volume permissions before modifying security settings.

## 10. Production Considerations

The CRC HostPath provisioner is suitable for local development and validation, not highly available production storage.

Production environments require:

- Supported enterprise CSI drivers.
- Storage performance and capacity planning.
- Backup and restore procedures.
- Encryption and access controls.
- Failure-domain and availability planning.
- Monitoring and alerting.
- Defined RPO and RTO objectives.

The persistence test validates pod recreation only. It does not validate node failure, storage replication or disaster recovery.

Future platform integrations may include Nutanix CSI and AWS EBS CSI.

## 11. References

- Kubernetes Persistent Volumes: https://kubernetes.io/docs/concepts/storage/persistent-volumes/
- Kubernetes Storage Classes: https://kubernetes.io/docs/concepts/storage/storage-classes/
- Project Roadmap: ../../../ROADMAP.md
