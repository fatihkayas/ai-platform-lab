# KAN-21 – Backup and Restore

## Objective

Validate application-level persistent data backup and recovery in OpenShift.

## Environment

- Platform: OpenShift CRC
- Namespace: ai-dev
- Deployment: storage-demo
- PVC: ai-storage-pvc
- Mount path: /data
- Backup destination: Windows host outside the CRC VM

## Implementation

1. Create dedicated test data on persistent storage.
2. Generate the original SHA256 checksum.
3. Transfer the file to the Windows host using Base64.
4. Verify backup integrity.
5. Simulate test file loss.
6. Restore the file from the backup.
7. Compare original and restored checksums.

## Troubleshooting

- Windows absolute paths caused an oc cp parsing error.
- The UBI Minimal container did not contain tar.
- Base64 transfer was selected as an alternative.
- The initial restore attempt failed due to invalid input and was retried.


## Validation

- Backup creation: PASSED
- Backup integrity: PASSED
- Restore execution: PASSED
- Restore checksum validation: PASSED
- Data integrity: VERIFIED

## Production Recommendations

- Use OADP or Velero for application backups.
- Store backups in independent object storage.
- Implement scheduled backups and retention policies.
- Enable encryption and immutable storage.
- Define RPO and RTO.
- Perform regular restore tests.
- Maintain separate etcd backups.

## Limitations

This implementation is a file-level proof of concept, not a complete disaster recovery solution. The backup remains on the same physical host.
