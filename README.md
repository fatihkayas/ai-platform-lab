# AI Platform Lab — Enterprise Data, AI & Cloud Platform Engineering

A hands-on laboratory for designing, implementing and operating scalable, secure and reliable enterprise data and AI platforms. This project extends existing OpenShift, GitOps, Nutanix and AWS work into Data Engineering, DataOps, MLOps and LLMOps.

![Roadmap](https://img.shields.io/badge/Roadmap-v4.1-2563eb) ![Status](https://img.shields.io/badge/Status-In_development-64748b) ![Architecture](https://img.shields.io/badge/Architecture-Data%20%26%20AI-0f766e)

[Roadmap](ROADMAP.md) · [Architecture](#target-data-flow) · [Engineering workflow](#engineering-workflow)

## Business use case

Use the separate Seiko Watch Store application as a source of schema and event contracts. Generate synthetic orders, products, customers and inventory; never use real customer data. Deliver revenue analytics, inventory risk, demand forecasting and a product RAG assistant.

## Target stack (not an implementation claim)

| Domain | Primary stack | Advanced / optional |
|---|---|---|
| Batch and transformation | Python, SQL, PostgreSQL, Airflow, dbt | NiFi for ingestion |
| Streaming and CDC | Redpanda (Kafka API), Debezium | Apache Kafka deployment |
| Lakehouse | Spark, Iceberg, MinIO | Delta Lake, Databricks |
| Cloud data | S3, Glue Catalog, Athena | ADF, ADLS, Redshift |
| MLOps | MLflow, Airflow, FastAPI | Feast, KServe |
| AI and LLMOps | pgvector, Ollama, RAG evaluation | vLLM, Langfuse, LangGraph, MCP |
| Platform | OpenShift, Kubernetes, Helm, Argo CD, Terraform | Azure, Nutanix, Bicep, Ansible |
| Operations | CI/CD, Prometheus, Grafana, OpenTelemetry | Governance, FinOps, IDP |

## Implementation status (pending M0 evidence review)

| Workstream | Status |
|---|---|
| Repository governance | Previously implemented; review pending |
| OpenShift, RBAC, SCC, networking, storage and GitOps | Previously validated; evidence review pending |
| Nutanix | Design and documentation |
| AWS infrastructure | In progress; Terraform evidence pending |
| Data Engineering, MLOps, AI/LLMOps | Planned |

## Target data flow

```mermaid
flowchart LR
  S[Seiko synthetic OLTP] --> A[Airflow batch] --> W[PostgreSQL warehouse] --> D[dbt marts]
  S --> C[Debezium] --> K[Redpanda] --> P[Spark streaming] --> I[Iceberg lakehouse]
  I --> G[S3 / Glue / Athena]
  D --> M[MLflow forecasting]
  G --> M
  G --> R[RAG / pgvector]
  classDef source fill:#334155,color:#fff,stroke:#64748b;
  classDef data fill:#1d4ed8,color:#fff,stroke:#93c5fd;
  classDef cloud fill:#0f766e,color:#fff,stroke:#5eead4;
  classDef ai fill:#6d28d9,color:#fff,stroke:#c4b5fd;
  class S source;
  class A,W,D,C,K,P,I data;
  class G cloud;
  class M,R ai;
```

## Engineering workflow

English documentation, Jira stories, ADRs, pull requests, automated tests, security reviews, failure exercises, runbooks, sprint reviews and retrospectives. Every completed claim requires evidence. See [ROADMAP.md](ROADMAP.md) for milestones and acceptance criteria.

## Engineering methods and quality gates

| Method | Practical evidence |
|---|---|
| Architecture trade-off analysis | ADR with constraints, alternatives and consequences |
| DataOps | Versioned contracts, reconciliation, backfill and CI tests |
| MLOps | Reproducible training, evaluation gate, registry and rollback |
| LLMOps | Versioned prompts, retrieval evaluation, injection tests and latency/cost reports |
| SRE | Freshness and completeness SLOs, recovery drills and postmortems |
| DevSecOps | Least privilege, secret scanning, dependency checks and threat model |
| Agile delivery | Jira acceptance criteria, PR review, demo and retrospective |

## Delivery strategy

```mermaid
flowchart LR
 M0[Evidence review] --> B[Batch MVP] --> C[CDC and lakehouse] --> A[AWS analytics] --> M[MLOps] --> S[Production readiness]
 S --> Z[Azure data] --> L[LLM engineering] --> E[Enterprise integration]
 classDef core fill:#1d4ed8,color:#fff,stroke:#93c5fd;
 classDef advanced fill:#6d28d9,color:#fff,stroke:#c4b5fd;
 class M0,B,C,A,M,S core;
 class Z,L,E advanced;
```

All delivery dates are estimates. This is a learning portfolio, not a claim of production certification or senior professional experience in every domain.

## Author

Mehmet Fatih Yasar — DevOps / Platform Engineer, IT Consultant.

## Documentation & Engineering History

| Document | Description |
|---|---|
| [Current Roadmap v4.1](ROADMAP.md) | Enterprise Data, AI and Platform Engineering |
| [Historical Roadmap v3.0](docs/roadmap/ROADMAP-v3.0.md) | Original P00-P23 engineering phases |
| [Historical README v3.0](docs/roadmap/README-v3.0.md) | Previous architecture and technical documentation |

> Build incrementally. Automate consistently.
> Secure by design. Validate before claiming completion.
