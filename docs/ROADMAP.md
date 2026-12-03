# AI Platform Lab | Enterprise Engineering Roadmap

> Hybrid Cloud · Platform Engineering · AI/MLOps · DevSecOps · SRE

| Document control | Value |
|---|---|
| Version | 1.0 |
| Updated | 2026-12-03 |
| Status | Proposed baseline |
| Delivery horizon | 10–12 weeks (indicative) |
| Target platforms | OpenShift / Nutanix NKP / AWS EKS |
| Tracking | Jira |
| Knowledge base | Confluence |
| Source of truth | Git repository |

## 1. Mission and scope

Build a reproducible, secure and observable hybrid platform capable of delivering application and AI workloads through declarative infrastructure and GitOps. Demonstrate enterprise engineering practices in a constrained learning environment rather than claim production readiness.

## 2. Target architecture

```mermaid
flowchart TD
    D[Developer] --> G[GitHub repository]
    G --> C[CI: tests, Gitleaks, Trivy, SBOM, signing]
    C --> R[Container registry]
    G --> A[Argo CD]
    G --> F[Flux CD]
    G --> T[Terraform]
    A --> O[OpenShift / CRC]
    F --> N[Nutanix NKP]
    T --> E[AWS EKS]
    A --> E
    R --> O
    R --> N
    R --> E
    O --> W[Application and AI workloads]
    N --> W
    E --> W
    W --> S[Metrics, logs, alerts and recovery]
```

Argo CD and Flux must have non-overlapping resource ownership. The diagram represents the target design, not deployed infrastructure.

## 3. Delivery timeline

```mermaid
gantt
    title Indicative 12-week delivery plan
    dateFormat YYYY-MM-DD
    axisFormat %d %b
    section Foundation
    P0 Repository guardrails :p0, 2026-11-30, 7d
    P1 OpenShift foundation :p1, 2026-12-03, 18d
    section Delivery and AI
    P2 Secure supply chain :p2, after p1, 7d
    P3 AI platform :p3, after p2, 14d
    section Hybrid
    P4 Nutanix evaluation :p4, after p3, 7d
    P5 Hybrid AWS :p5, after p4, 14d
    section Operations
    P6 SRE and observability :p6, after p5, 7d
    P7 Developer platform :p7, after p6, 7d
    P8 Final demonstration :p8, after p7, 7d
```

Dates are planning assumptions, not commitments. Security and observability are cross-cutting responsibilities from day one.

## 4. Implementation phases and exit gates

| Phase | Deliverable | Exit gate | Status |
|---|---|---|---|
| P0 | Repository guardrails | Mandatory CI and repository controls verified | Closure pending |
| P1 | OpenShift foundation | Healthy cluster and GitOps deployment | Preflight started |
| P2 | Secure supply chain | Scanned, signed and traceable artifacts | Planned |
| P3 | AI platform | Working RAG and measured inference | Planned |
| P4 | Nutanix platform | Architecture and integration evidence | Planned |
| P5 | Hybrid AWS | Reproducible EKS and cost controls | Planned |
| P6 | SRE | Tested alerts and recovery | Planned |
| P7 | IDP | Repeatable developer onboarding | Planned |
| P8 | Final demonstration | Evidence-backed technical presentation | Planned |

### P0 — Repository Guardrails
**Objective:** Establish a secure engineering foundation.
- Repository assessment, structure, README and roadmap.
- Gitignore, pre-commit, Commitizen and Conventional Commits.
- Branch protection, required status checks and CI validation.
- Gitleaks working-tree and history scanning; positive and negative tests.
- Record architecture decisions and synchronize Jira and Confluence.

**Acceptance:** Clean main branch, passing mandatory checks, demonstrated rejection of invalid changes, reviewed documentation.

**Evidence:** PRs, CI logs, ruleset configuration and Confluence review records.

### P1 — OpenShift Foundation
**Objective:** Bootstrap and operate a local OpenShift platform.
- Validate Hyper-V, CRC compatibility and resource capacity.
- Configure CRC, initialize cluster and configure oc access.
- Validate nodes, cluster operators, events and API health.
- Study RHCOS, operators and reconciliation.
- Configure projects, RBAC, SCC, quotas and resource limits.
- Validate Services, Routes, TLS, NetworkPolicy and persistent storage.
- Install OpenShift GitOps and deploy a sample application.
- Test rollback and backup/restore where supported; document CRC limitations.

**Acceptance:** Healthy cluster, working route, bound storage, successful GitOps sync, demonstrated access restrictions and documented troubleshooting.

**Evidence:** Sanitized CLI output, manifests, GitOps status and operational runbook.

### P2 — Secure Software Supply Chain
**Objective:** Build a verifiable artifact delivery lifecycle.
- GitHub Actions build/test pipeline and GHCR registry.
- SAST, Trivy scanning, Syft SBOM and Cosign signing.
- Immutable digest-based promotion and admission policy.
- Vulnerability remediation and exception workflow.

**Acceptance:** Traceable signed artifact with SBOM; policy rejects a deliberately non-compliant test artifact.

### P3 — AI Platform
**Objective:** Operate resource-aware AI workloads.
- Ollama model serving, Qdrant and a sample RAG application.
- Persistent storage, model versioning and health probes.
- Resource limits, inference latency and throughput measurement.
- Langfuse integration where feasible; avoid recording sensitive prompts.

**Acceptance:** Successful end-to-end RAG request, reproducible deployment and documented performance baseline. Use small CPU-compatible models on the local host.

### P4 — Nutanix Platform
**Objective:** Evaluate private-cloud Kubernetes architecture.
- Study AHV, Prism, HCI storage and NKP lifecycle.
- Bootstrap NKP if licensed infrastructure is available.
- Validate Flux GitOps and shared platform components where feasible.
- Compare OpenShift and NKP using an ADR.

**Acceptance:** Architecture comparison and documented hands-on evidence or explicitly identified access limitations. Simulation is not equivalent to NKP validation.

### P5 — Hybrid Cloud / AWS
**Objective:** Provision a reproducible public-cloud environment.
- Terraform modules, remote state, locking and drift detection.
- AWS networking, IAM, short-lived credentials and EKS.
- Multi-cluster GitOps and environment-specific overlays.
- Budget alerts, cost estimates and teardown verification.

**Acceptance:** Reviewed Terraform plan, reproducible deployment, verified access controls and confirmed resource teardown. USD 10 budget alert is a notification, not a spending cap.

### P6 — SRE and Observability
**Objective:** Make platform reliability measurable.
- Prometheus, Grafana, centralized logs and actionable alerts.
- Define SLIs, SLOs, error budgets and escalation procedures.
- Test controlled failures, recovery and backup/restore.
- Define RPO/RTO targets and write blameless postmortems.

**Acceptance:** Measured service health, demonstrated alert delivery, recorded recovery results and operational runbooks.

### P7 — Internal Developer Platform
**Objective:** Standardize developer self-service.
- Golden paths, reusable Helm charts and application templates.
- Automated namespace provisioning and standardized CI/CD.
- Security, resource limits and observability defaults.

**Acceptance:** A sample developer can onboard and deploy an application using the documented workflow without manual cluster-admin intervention.

### P8 — Certification and Final Demonstration
**Objective:** Consolidate technical and operational competence.
- Kubernetes/OpenShift administration and troubleshooting exercises.
- Architecture review, end-to-end demonstration and retrospective.
- Certification-oriented exercises and German technical mock interviews.

**Acceptance:** Evidence-backed demonstration, reviewed ADRs, documented limitations and prioritized follow-up backlog.

## 5. Architecture decision register

| ADR | Topic | Status |
|---|---|---|
| 0001 | Argo CD and Flux ownership | Proposed / verify existing record |
| 0002 | OpenShift versus NKP | Proposed / verify existing record |
| 0003 | Immutable artifact promotion | Proposed |
| 0004 | SBOM, signing and admission | Proposed |
| 0005 | Terraform state and drift | Proposed |
| 0006 | Secrets and workload identity | Proposed |
| 0007 | SLO and error budgets | Proposed |
| 0008 | Backup and recovery | Proposed |
| 0009 | Model serving and versioning | Proposed |

Each ADR records context, options, decision, consequences and status.

## 6. Repository target layout

```text
ai-platform-lab/
├── .github/workflows/
├── docs/
│   ├── ROADMAP.md
│   ├── adr/
│   └── runbooks/
├── clusters/
│   ├── crc/
│   ├── nkp/
│   └── eks/
├── infrastructure/terraform/
├── platform/
├── ai/
├── .gitignore
├── .pre-commit-config.yaml
├── Makefile
└── README.md
```

This is the proposed target layout; actual repository contents must be verified before restructuring.

## 7. Engineering operating model

```mermaid
flowchart LR
    J[Jira refinement] --> B[Feature branch]
    B --> I[Implementation]
    I --> V[Local validation]
    V --> P[Pull request and CI]
    P --> R[Review]
    R --> M[Merge]
    M --> C[Confluence evidence]
    C --> D[Jira Done]
```

| Role | Responsibility |
|---|---|
| Product Owner | Scope, priority, acceptance criteria |
| Scrum Master | Cadence, impediments, retrospective |
| Architect | ADRs, dependencies, trade-offs |
| Platform Engineer | Implementation, testing, operations |
| Reviewer | Security, maintainability, evidence |

Roles are simulated within the learning project. Technical communication is English; technical mock interviews are German.

## 8. Definition of Done

- [ ] Acceptance criteria satisfied and evidence recorded.
- [ ] Security and architecture implications reviewed.
- [ ] Positive and negative tests completed where applicable.
- [ ] Mandatory CI checks passed and PR merged where applicable.
- [ ] Documentation and operational runbooks updated.
- [ ] Jira and Confluence synchronized.
- [ ] Limitations and follow-up work explicitly recorded.

## 9. Risk register

| Risk | Impact | Mitigation |
|---|---|---|
| Older CPU and limited local capacity | High | Verify CRC compatibility; use lightweight workloads or k3s fallback |
| NKP access unavailable | High | Architecture evaluation; explicitly record missing hands-on validation |
| AWS cost overrun | High | Estimate cost, alert at USD 10, destroy and verify resources |
| Secret exposure | High | Gitleaks, least privilege, short-lived credentials, rotation |
| GitOps ownership conflict | High | Separate controller scopes and document ownership |
| CRC differs from production | Medium | Document single-node limitations; do not claim HA |
| Dependency or version incompatibility | Medium | Pin supported versions and validate prerequisites |

## 10. Current delivery checkpoint

As of 2026-12-03:

| Item | Evidence / status |
|---|---|
| KAN-5 | Merged, a9e50fc |
| KAN-8 | PR #3 merged, 6c71631; clean main |
| Other P0 controls | Jira and repository reconciliation pending |
| Hyper-V | Enabled; hypervisor present; vmms and vmcompute running |
| CRC | 2.65.0+ installed; setup pending |
| Proposed CRC resources | 6 vCPU / 16 GiB RAM / 100 GB disk; verify requirements |
| OpenShift cluster | Not yet deployed |
| Next action | Close P0 evidence gaps and execute P1 CRC setup |

## 11. Change control

Update this roadmap through reviewed pull requests. Maintain delivery status in Jira, operational knowledge in Confluence and implementation evidence in Git. Do not mark a phase complete until its exit gate is satisfied or a documented exception is accepted.
