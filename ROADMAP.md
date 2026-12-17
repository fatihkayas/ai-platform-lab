# AI Platform Lab — Engineering Roadmap v4.2

> From a working data platform to an enterprise AI & data platform — built incrementally, validated before claimed.

![Core](https://img.shields.io/badge/Core-16_weeks-2563eb) ![Advanced](https://img.shields.io/badge/Advanced-optional-6d28d9) ![Status](https://img.shields.io/badge/Status-Draft-64748b)

[Project overview](README.md)

## 1. Document Control

| Attribute | Value |
|---|---|
| Version | 4.2 (draft) |
| Updated | 2026-12-17 |
| Author | Mehmet Fatih Yasar |
| Supersedes | ROADMAP v3.0 (P00–P23) |
| Source of Truth | GitHub |
| Tracking | Jira (KAN) |
| Evidence | Confluence + linked PRs |
| Cloud Budget Alert | USD 10 |

### What changed from v3.0

- Preserve historical P00–P23 (archived in `docs/roadmap/`) and add a 16-week core track. An optional advanced track follows only after the core track is complete.
- Completed work P00–P02 and in-progress P03 are **preserved** with their Jira Epics.
- A new **data engineering track** built around a real business data source: **Seiko Watch Store**.
- **One primary stack.** Alternatives are compared in ADRs, not installed.
- Security, testing and observability start in week 1, not at the end.

## 2. Principles

1. **Evidence before claim.** A status is `Done` only when it links to code, a PR or a validation record in this repository.
2. **One primary technology per problem.** Alternatives are documented in ADRs.
3. **Local first, cloud second.** Everything runs on one workstation with Docker Compose before anything is deployed to the cloud.
4. **Every phase ends with a demo** that can be shown in under 10 minutes.
5. **Every phase includes failure exercises.** Showing a pipeline that breaks and recovers is worth more than one that only works.
6. **Cost is a requirement.** Cloud resources are created by Terraform, tagged, and destroyed after validation.

## 3. Status Legend

| Status | Meaning |
|---|---|
| Done | Implemented and validated; evidence linked |
| In progress | Work started; partial evidence exists |
| Planned | Scheduled in the 16-week core track |
| Optional | Advanced track; started only after the core track, one workstream at a time |
| Later | Backlog; not scheduled; no implementation claim |

## 4. Business Use Case — Seiko Watch Store

The Seiko Watch Store (PERN stack, PostgreSQL, Kafka/Redpanda events) is the business data source.

**Business questions the platform must answer:**

| Question | Data product |
|---|---|
| Daily revenue by product, collection and country | `fct_orders`, `dim_product`, `dim_customer` |
| Conversion from cart to order | `fct_cart_events` |
| Stock running low for best sellers | `mart_inventory_risk` |
| Customer lifetime value and repeat purchase rate | `mart_customer_ltv` |
| Price changes over time | `dim_product` (SCD Type 2) |

Synthetic data is generated with a seed script (Faker) at a configurable volume. **No real customer data is used** (GDPR).

## 5. Primary Stack

| Concern | Primary choice | Alternatives (ADR only) | ADR |
|---|---|---|---|
| Source database | PostgreSQL (Seiko OLTP) | MongoDB (out of scope for core) | — |
| Orchestration | Apache Airflow (LocalExecutor) | Dagster, Prefect | ADR-0003 |
| Transformation | dbt Core | SQLMesh | ADR-0004 |
| Local warehouse | PostgreSQL (separate instance) | DuckDB | ADR-0005 |
| Event streaming | Redpanda (Kafka API) | Apache Kafka (KRaft), Confluent | ADR-0006 |
| CDC | Debezium (Kafka Connect) | NiFi, custom polling | ADR-0007 |
| Batch processing | PySpark (local mode) | Databricks, AWS Glue jobs | ADR-0008 |
| Table format | Apache Iceberg | Delta Lake, Hudi | ADR-0009 |
| Object storage | MinIO (local) / Amazon S3 (cloud) | ADLS Gen2 | ADR-0010 |
| Cloud query engine | Amazon Athena + Glue Data Catalog | Redshift, Snowflake, Databricks SQL | ADR-0010 |
| Data quality | dbt tests + Soda Core | Great Expectations | ADR-0011 |
| Dashboard | Metabase | Superset, Grafana | — |
| ML tracking (Phase 4) | MLflow | Weights & Biases | Later ADR |
| Vector store (Phase 4) | pgvector | Qdrant | Later ADR |

**Cloud choice:** AWS is primary because the Terraform foundation (KAN-32) already exists. Azure (ADF, Databricks) is documented as an alternative in ADR-0010. If a target role requires Azure, this ADR is revisited **before** Phase 3 starts.

### Why Redpanda instead of Kafka

Redpanda exposes the Kafka API, so producers, consumers and Debezium work unchanged, while using far less memory on a workstation. Kafka (KRaft) remains the production reference in ADR-0006. Flink is not used: Spark and dbt cover the required processing.

## 6. Existing Work (Preserved)

| Phase | Workstream | Jira Epic | Status | Evidence |
|---|---|---|---|---|
| P00 | Repository Governance | KAN-1 | Done (review pending) | `.pre-commit-config.yaml`, `.github/workflows/ci.yaml`, PR #3 |
| P01 | OpenShift Foundation (CRC) | KAN-2 | Done (CRC) | `clusters/crc/`, `platform/gitops/`, PRs #5–#14 |
| P01b | OpenShift Developer Sandbox migration | KAN-2 | In progress | Assessment only |
| P02 | Nutanix Architecture | KAN-23 | Done (design only) | `docs/nutanix/`, PRs #15–#20 |
| P03 | AWS and Terraform | KAN-32 | In progress | Terraform code **not yet in repository** — see M0 |

v3.0 phases P04–P23 are merged into the core track below or moved to the Later backlog (Section 10).

## 7. Milestone M0 — Repository Consistency (Week 0, 1–2 days)

| Task | Acceptance criteria |
|---|---|
| Push existing Terraform VPC code | `infrastructure/terraform/aws/` exists; `terraform validate` passes in CI |
| Fix broken README links | Every relative link resolves (link check in CI) |
| Create `docs/adr/` | No ADRs exist at commit `2eb84f9`; start with the template, ADR-0001 and ADR-0002 |
| Add "What works today" table to README | Each row links to evidence |
| Review merged feature branches | Preserve branches and uncommitted work unless cleanup is explicitly approved |
| Archive v3.0 documents | `git mv` current README/ROADMAP to `docs/roadmap/README-v3.0.md` and `docs/roadmap/ROADMAP-v3.0.md` in the same PR as v4.2, so README links resolve |

## 8. Core Track (16 Weeks)

```mermaid
flowchart LR
    M0[M0 Repo consistency] --> D1[Phase 1<br/>Data Foundation<br/>W1-3]
    D1 --> D2[Phase 2<br/>Streaming + Lakehouse<br/>W4-6]
    D2 --> C1[Phase 3<br/>Cloud Data Platform<br/>W7-8]
    C1 --> X[Phase 4<br/>MLOps or AI<br/>W9-12]
    X --> P[Phase 5<br/>Production Readiness<br/>W13-16]
```

Weeks are an initial plan, not a promise. A phase is finished when its exit criteria are met.

### Cross-cutting from Week 1

| Area | Minimum from week 1 |
|---|---|
| Security | Gitleaks, no secrets in Git (`.env.example` only), least-privilege DB users |
| Testing | `pytest` for Python, `dbt build` (models + tests) in CI |
| Observability | Version-compatible Airflow deadline monitoring and failure alerts; pipeline run log table |
| Documentation | ADR for every primary technology choice |
| Cost | Local only until Phase 3 |

---

### Phase 1 — Data Engineering Foundation (Weeks 1–3)

**Goal:** A daily batch pipeline from the Seiko OLTP database to a dimensional model with tests.

```mermaid
flowchart LR
    SEED[Seed generator] --> OLTP[(Seiko PostgreSQL)]
    OLTP --> AF[Airflow DAG<br/>incremental extract]
    AF --> RAW[(Warehouse: raw)]
    RAW --> DBT[dbt: staging → marts]
    DBT --> MART[(Warehouse: marts)]
    MART --> MB[Metabase]
```

**Scope**
- Docker Compose: Seiko PostgreSQL, warehouse PostgreSQL, Airflow, Metabase
- Incremental extraction by `updated_at` watermark
- dbt layers: `staging`, `intermediate`, `marts`
- Star schema: `fct_orders`, `fct_order_items`, `dim_customer`, `dim_product` (SCD2 via dbt snapshot), `dim_date`
- dbt tests: `unique`, `not_null`, `relationships`, `accepted_values`, freshness
- Idempotent loads (re-running a day produces the same result)
- Backfill DAG parameterised by date range

**Acceptance criteria**
- [ ] `make up` starts the stack on a 16 GB workstation
- [ ] A DAG run loads one day of data end to end in under 5 minutes
- [ ] Re-running the same day causes no duplicate rows
- [ ] A 30-day backfill completes and row counts match the source
- [ ] All dbt tests pass in CI on every pull request
- [ ] Price change in source creates a new SCD2 row in `dim_product`

**Failure exercises**
- Source DB down during extract → task retries, then alerts; no partial load committed
- A duplicate order inserted → dbt `unique` test fails the run
- Late-arriving order for a closed day → backfill corrects the mart

**Interview focus:** incremental loads vs full loads, idempotency, star schema vs OBT, SCD types, backfill strategy.

---

### Phase 2 — Streaming, CDC and Lakehouse (Weeks 4–6)

**Goal:** Replace watermark extraction with CDC and land data in an Iceberg lakehouse.

```mermaid
flowchart LR
    OLTP[(Seiko PostgreSQL)] --> DBZ[Debezium]
    DBZ --> RP[Redpanda]
    RP --> SS[Spark Structured Streaming]
    SS --> BR[Bronze: Iceberg on MinIO]
    BR --> SP[PySpark]
    SP --> SI[Silver]
    SI --> GO[Gold]
    GO --> DBT[dbt / query engine]
```

**Scope**
- Debezium PostgreSQL connector (logical replication), Schema Registry (Redpanda built-in)
- Bronze / Silver / Gold on Iceberg with a local catalog
- PySpark jobs: deduplication, merge (upsert) into Silver, Gold aggregates
- Data contracts for `orders` and `order_items` (schema + required fields + owner)
- Data quality checks with Soda Core between layers
- Basic lineage via dbt docs

**Acceptance criteria**
- [ ] Insert/update/delete in source is visible in Silver within 2 minutes
- [ ] Adding a nullable column in source does not break the pipeline (schema evolution)
- [ ] Removing a required column is blocked by the data contract check
- [ ] Replaying a topic from offset 0 produces identical Silver tables (idempotent merge)
- [ ] Iceberg time travel query returns yesterday's snapshot

**Failure exercises**
- Debezium connector stopped for 1 hour → resumes from stored offset, no data loss
- Replication slot growing → detect and document the risk to the source database
- Poison message in topic → routed to dead-letter topic, pipeline continues

**Interview focus:** CDC vs batch extraction, exactly-once vs at-least-once, schema evolution, Iceberg vs Delta, small-files problem, partitioning.

---

### Phase 3 — Cloud Data Platform on AWS (Weeks 7–8)

**Goal:** Run the lakehouse on AWS with Terraform, short-lived credentials and controlled cost. Reuses KAN-34 to KAN-38.

**Scope**
- Remote state in S3 with locking (KAN-36)
- GitHub Actions OIDC, separate plan/apply roles (KAN-35, KAN-38)
- S3 buckets per layer, encryption, versioning, lifecycle rules
- Glue Data Catalog for Iceberg tables, Athena for queries
- dbt against Athena (`dbt-athena`)
- Budget alert verified (KAN-34)

**Acceptance criteria**
- [ ] `terraform apply` from CI with OIDC; no long-lived keys exist
- [ ] Gold tables queryable in Athena; dbt tests pass against Athena
- [ ] Monthly cost estimate documented and below USD 10
- [ ] Verify cleanup of chargeable workload resources; separately account for retained state, logs and backups

**Interview focus:** IAM for data platforms, S3 layout and partitioning, Athena cost model, Terraform state security.

---

### Phase 4 — MLOps **or** AI/LLM (Weeks 9–12)

Core choice: Option A (MLOps). Option B is scheduled in the advanced track; priorities may be revised through an ADR.

| Option A — MLOps | Option B — AI/LLM |
|---|---|
| Demand forecast per product from Gold tables | RAG assistant over product catalog and order FAQ |
| MLflow tracking and model registry | pgvector embeddings, hybrid search |
| Training DAG in Airflow | Ollama (local) model inference |
| Model served via FastAPI container | Evaluation set and regression tests for answers |
| Drift report on weekly data | Prompt injection and PII guardrails |

Acceptance criteria: reproducible training with pinned data and code versions; compare against a naive forecast baseline using time-based validation; register a model only after evaluation passes; serve a versioned model; demonstrate rollback and drift reporting.

---

### Phase 5 — Production Readiness (Weeks 13–16)

- SLIs/SLOs for the pipeline: freshness, completeness, success rate; error budget
- OpenTelemetry + Prometheus + Grafana for pipeline and platform metrics
- Disaster recovery: restore PostgreSQL and rebuild Silver/Gold from Bronze; RPO/RTO measured
- Validate sandbox quotas and permissions; deploy a representative subset via Argo CD or use a local Kubernetes profile
- Threat model, GDPR data inventory, cost review
- Final 10-minute end-to-end demonstration

**Acceptance criteria**
- [ ] SLO dashboard with at least three SLIs
- [ ] Documented restore with measured RTO
- [ ] One incident postmortem written from a real failure exercise

## 9. Architecture Decision Records

| ADR | Decision | Status |
|---|---|---|
| ADR-0001 | Argo CD on OpenShift; Flux for NKP (design) | To write |
| ADR-0002 | Move from local CRC to OpenShift Developer Sandbox | To write |
| ADR-0003 | Airflow as orchestrator | To write (Phase 1) |
| ADR-0004 | dbt Core for transformations | To write (Phase 1) |
| ADR-0005 | PostgreSQL as local warehouse | To write (Phase 1) |
| ADR-0006 | Redpanda locally, Kafka as production reference | To write (Phase 2) |
| ADR-0007 | Debezium for CDC instead of NiFi | To write (Phase 2) |
| ADR-0008 | PySpark local mode before Databricks/Glue | To write (Phase 2) |
| ADR-0009 | Iceberg over Delta Lake | To write (Phase 2) |
| ADR-0010 | AWS (S3, Glue Catalog, Athena) as primary cloud | To write (Phase 3) |
| ADR-0011 | dbt tests + Soda Core for data quality | To write (Phase 2) |

## 10. Later Backlog (not scheduled, no implementation claim)

| Item | Origin |
|---|---|
| Nutanix hands-on, NKP, CSI | v3.0 P05, P06 |
| Azure AKS and AVS | v3.0 P07 |
| Hybrid multi-cluster GitOps | v3.0 P08 |
| Linux and Ansible | v3.0 P09 |
| Keycloak, Vault, cert-manager | v3.0 P12, P13 |
| Velero/OADP cluster backup | v3.0 P15 |
| Feast, DVC, GPU inference, vLLM | v3.0 P16–P19 |
| Backstage IDP | v3.0 P21 |
| Chaos engineering, performance testing | v3.0 P22 |
| Flink, NiFi, Redshift, Snowflake | ADR alternatives only |

## 11. Sprint Cadence

- 1-week sprints; Jira Epic per phase, Story per scope item, acceptance criteria copied from this roadmap
- Sprint review = recorded demo of the phase increment
- Retrospective notes in Confluence
- Definition of Done unchanged from v3.0

## 12. Advanced Specialization Track (Optional, after Week 16)

Rules: start only after Phase 5 exit criteria are met; run **one workstream at a time**; choose the order by target role. Azure/Delta Lake is a **comparison lab** for ADR-0009 and ADR-0010, not a second production stack.

| Track | Workstream | Exit evidence |
|---|---|---|
| A | Azure Data Engineering: ADF, ADLS, Databricks, Delta Lake | Incremental pipeline, quality tests, cost report and AWS comparison ADR |
| B | AI / LLM Engineering: RAG, pgvector, hybrid retrieval, Ollama | Versioned evaluation dataset, retrieval and answer quality report, injection tests, p95 latency |
| C | Advanced MLOps and LLMOps: KServe, Langfuse, agents and MCP | Model rollback, trace-based debugging, restricted tool permissions and regression tests |
| D | Enterprise integration: governance, lineage, hybrid GitOps, FinOps | Lineage demo, threat model, recovery drill and cost review |

These are planning estimates, not delivery commitments. Prioritize a working vertical slice before optional integrations.

## 13. Engineering refinements and open decisions

- Batch: use a composite watermark (updated_at, primary key), overlap window, idempotent upserts, reconciliation and explicit delete handling. Practice SQL window functions, CTEs, EXPLAIN and Python packaging/testing.
- CDC: select and validate a compatible Spark/Iceberg/catalog version set; use Spark Structured Streaming with durable checkpoints to write Bronze. Preserve source keys, offsets and operation types; handle tombstones, deletes, ordering and replay in Silver. Benchmark compaction, partitioning and skew.
- Hardware: 16 GB lightweight profile (batch only); approximately 32 GB desktop profile (streaming or ML, not all services simultaneously). Verify available RAM and container runtime first.
- Kubernetes: introduce a representative workload and Helm/GitOps smoke test during Phase 1 or 2; avoid requiring the whole stack to fit a sandbox.
- Cloud: budget alerts are not spending caps. Estimate costs before apply, enforce tagging, use manual apply approval and verify cleanup.
- NiFi: optional focused ingestion lab for REST/CSV, with backpressure, provenance and error routing; do not duplicate Debezium CDC.
- Governance: add OpenLineage/OpenMetadata only after a stable pipeline; document ownership, contracts and synthetic-data policy.
- Historical work: preserve the original v3.0 roadmap and ADRs in Git; verify all Jira and PR references during M0. Evidence in Section 6 was checked against repository commit `2eb84f9` (files and PRs exist); Jira and Confluence status still need verification.
- The local Iceberg catalog choice (e.g. JDBC/PostgreSQL vs REST catalog) remains an explicit decision in ADR-0009.
- Phase 4 heading keeps both options for traceability; Option A is the committed core choice.

## 14. Delivery gates and engineering evidence

| Gate | Required evidence |
|---|---|
| Design | Business outcome, constraints, ADR and threat assessment |
| Build | Reproducible environment, version pins, automated tests |
| Validate | Data reconciliation, failure exercise, benchmark with dataset size and hardware |
| Operate | SLOs, alerts, runbook, recovery and cost report |
| Review | PR, Jira acceptance criteria, demo and retrospective |

```mermaid
flowchart LR
 R[Requirements] --> D[ADR and design] --> I[Implementation] --> T[Tests and failure drills] --> O[Operational evidence] --> V[Review]
 V --> R
 classDef gate fill:#0f766e,color:#fff,stroke:#5eead4;
 class R,D,I,T,O,V gate;
```
