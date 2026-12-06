# KAN-29 – Nutanix CSI Integration

## 1. Objective

Design persistent storage integration between Kubernetes and Nutanix infrastructure using the Container Storage Interface (CSI).

## 2. Architecture Components

| Component | Responsibility |
|---|---|
| Nutanix CSI Driver | Kubernetes storage integration |
| CSI Controller | Volume provisioning and lifecycle operations |
| CSI Node Plugin | Volume mounting and node-level operations |
| StorageClass | Storage provisioning configuration |
| PersistentVolume | Provisioned storage resource |
| PersistentVolumeClaim | Application storage request |
| Nutanix Volumes | Block storage services |
| Nutanix Files | File storage services |
| AOS | Distributed storage foundation |

## 3. Storage Provisioning Workflow

```mermaid
flowchart TD
    A[Application Pod] --> B[PersistentVolumeClaim]
    B --> C[StorageClass]
    C --> D[CSI Controller]
    D --> E[Nutanix Storage Backend]
    E --> F[PersistentVolume]
    F --> G[CSI Node Plugin]
    G --> A
```

## 4. Storage Access Modes

| Access Mode | Description |
|---|---|
| RWO | Read-write access from a single node |
| RWX | Read-write access from multiple nodes |
| ROX | Read-only access from multiple nodes |
| RWOP | Read-write access from a single pod |

Supported access modes depend on the CSI driver, storage backend and Kubernetes version.

## 5. StorageClass Design

Production StorageClasses should define:

- Supported CSI provisioner.
- Storage backend parameters.
- Reclaim policy.
- Volume binding mode.
- Volume expansion support.
- Performance and availability requirements.

## 6. Security

- Store infrastructure credentials securely.
- Apply least-privilege permissions.
- Encrypt storage traffic where supported.
- Enable encryption at rest where supported.
- Restrict unauthorized storage access.
- Monitor storage-related audit events.

## 7. Troubleshooting

```bash
kubectl get csidrivers
kubectl get storageclass
kubectl get pv
kubectl get pvc -A
kubectl get volumeattachments
kubectl get events -A
```

For pending PVCs:

1. Verify the StorageClass.
2. Check PVC events.
3. Verify CSI controller health.
4. Check backend authentication.
5. Verify storage capacity.
6. Analyze network connectivity.
7. Review CSI logs.

## 8. Production Best Practices

- Use dynamic volume provisioning.
- Define workload-specific storage policies.
- Monitor storage latency and capacity.
- Use supported CSI driver versions.
- Implement independent backups.
- Validate volume restoration regularly.
- Manage storage configuration declaratively.

## 9. Validation

Conceptual integration design only.

No live Nutanix CSI environment is available. Volume provisioning, attachment, expansion and recovery have not been experimentally validated.
