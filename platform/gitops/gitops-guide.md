# OpenShift GitOps

## Overview
Declarative installation of Red Hat OpenShift GitOps
using OLM and Kustomize.

## Configuration
- Operator: openshift-gitops-operator
- Channel: gitops-1.22
- Installed version: 1.22.5
- Catalog: redhat-operators
- Approval: Manual
- Namespace: openshift-operators

## Installation

    oc apply -k platform/gitops --dry-run=server
    oc apply -k platform/gitops

Review and approve the generated InstallPlan.

## Validation

    oc get csv -n openshift-operators
    oc get pods -n openshift-gitops
    oc get argocd -A
    oc get routes -n openshift-gitops

## Results
- Operator installation succeeded.
- All eight GitOps pods are running.
- Zero container restarts.
- HTTPS dashboard access verified.

## Security
- Manual operator upgrade approval.
- TLS re-encryption.
- No credentials stored in Git.
- Application-level RBAC review required.

## Limitations
- Single-node CRC environment.
- No production-grade high availability.
- Release compatibility not independently verified.

## Jira
KAN-19 - Install OpenShift GitOps


## AWS Cloud Infrastructure

### AWS Network Architecture

- [Architecture Diagram](docs/architecture/diagrams/aws-vpc-network.md)
- [Technical Documentation](docs/aws/05-vpc-networking.md)
- [Terraform Implementation](infrastructure/terraform/aws/)
- [Reusable VPC Module](infrastructure/terraform/modules/vpc/)


![AWS VPC Network Architecture](docs/architecture/diagrams/aws-vpc-network.svg)

**Status:** Terraform Plan Validated
