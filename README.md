# AERYN

AERYN is an independent Vectolith product initiative focused on autonomous intelligence and deep-research synthesis.

AERYN owns its own product requirements, research workflow, source discovery and retrieval, provenance and citation handling, evidence reconciliation, synthesis outputs, user data, runtime, evaluation and release lifecycle. It is not a Velnor feature, a shared company runtime, or a dependency of another Vectolith product. It must be independently buildable, deployable and operable when no other Vectolith product is available.

## Current status

This repository currently contains only an initial product identity. The detailed product requirements, architecture, threat model, implementation, tests and release evidence have not yet been established. The scope above is a product charter, not a claim that these capabilities are implemented.

## Independence requirements

- Own application runtime, configuration, storage, identity and authorization.
- Own research data, source provenance, retention and deletion controls.
- Own external provider credentials and service limits.
- Own CI, tests, deployment, monitoring and release process.
- Any optional external or Vectolith-product integration must be replaceable and nonessential to AERYN's core purpose.
