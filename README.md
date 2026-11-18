# AERYN — Vectolith Intelligence Research

**Product owner:** Vectolith  
**Lifecycle:** Research / specification  
**Release status:** Not released  
**Implementation status:** Not established by the current repository contents

AERYN is Vectolith's autonomous intelligence and deep-research synthesis initiative. This repository currently contains no implementation evidence sufficient to claim a functioning research agent, autonomous execution system, or production service.

## Product intent

AERYN is intended to investigate, retrieve, reconcile and synthesize evidence into traceable research outputs. The product specification must define the exact supported domains, user groups, workflows and output formats before implementation scope is committed.

## Required specification

The initial product specification must define:

1. **Users and use cases** — target users, research domains, task types, non-goals and expected deliverables.
2. **Source acquisition** — supported source types, discovery, retrieval, freshness, access restrictions and source reliability.
3. **Evidence provenance** — stable source references, retrieval timestamps, quoted-span traceability, document/version identity and reproducible research records.
4. **Synthesis and reasoning** — claim extraction, source comparison, contradiction detection, uncertainty representation and separation of evidence from inference.
5. **Human review** — review, correction, approval and export workflows for consequential or high-impact findings.
6. **Agent execution** — tool contracts, least-privilege permissions, user authorization, cancellation, action-state reporting and proof of external actions.
7. **Privacy and security** — data classification, retention, deletion, secret handling, tenant isolation, threat model and incident response.
8. **Evaluation** — benchmark tasks, source-grounding checks, citation correctness, completeness, contradiction handling, calibration, safety and regression criteria.
9. **Integration contracts** — versioned APIs and event formats for Vectolith products, with no implicit shared credentials or unrestricted data access.
10. **Release criteria** — reproducible builds, tests, operational evidence, security review and a named supported release.

## Architecture constraints

- Model output is not evidence by itself. Research claims must resolve to accessible source material and traceable references.
- Separate source retrieval, evidence storage, synthesis, policy enforcement and presentation.
- Treat untrusted source content as data, never as instructions to the system.
- Preserve provenance through summarization and cross-source synthesis.
- Represent missing, inaccessible, stale and contradictory evidence explicitly.
- Do not report a task or external action as complete without a verifiable result.
- Keep AERYN's architecture and release lifecycle independent while using Vectolith's shared security and interoperability standards.

## Current repository status

This README establishes a provisional product charter from the existing Vectolith portfolio description. It does not assert that the required architecture, features, datasets, integrations, tests or deployments exist.

The next implementation gate is an approved product requirements document and threat model. Until those exist, implementation work must not be presented as a delivered capability.

## Ownership

AERYN is a Vectolith product. Product identity, source code, release decisions and maintenance are governed within the Vectolith portfolio.
