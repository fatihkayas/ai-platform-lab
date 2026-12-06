# GitOps Demo Application

## Overview

KAN-20 demonstrates declarative application delivery on OpenShift using Argo CD and Kustomize.

## Architecture

- Deployment: Stateless HTTP application.
- Service: Internal ClusterIP connectivity.
- Route: HTTPS with edge TLS termination.
- AppProject: Repository and namespace restrictions.
- RBAC: Namespace-scoped deployment permissions.
- Application: Automated synchronization, pruning and self-healing.

## Deployment

Argo CD reconciles application manifests from the main branch.

## Validation

```bash
oc get applications -n openshift-gitops
oc get pods,svc,route -n ai-dev -l app=gitops-demo
```

## Security

Non-root execution, restricted capabilities, seccomp and resource limits.

## Limitations

The application uses a version tag rather than an immutable image digest. Runtime synchronization, self-healing, pruning and rollback tests are pending.
