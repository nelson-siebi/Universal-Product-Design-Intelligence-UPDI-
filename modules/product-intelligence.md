# Module: Product Intelligence

**Parent Skill**: [SKILL.md](../SKILL.md)  
**Primary Stages**: Discovery, Product Modeling  
**Companion Resource**: [Product Context Template](../resources/product-context-template.md)

## Purpose

Establish a verified, structured understanding of the product, its sector, business objectives, users, roles, permissions, workflows, data boundaries, and constraints before any interface structure is proposed.

---

## 1. Product & Sector Classification

Identify the exact product category without forcing it into a rigid stereotype. Explicitly account for hybrid or emerging products that span multiple categories:

- **Operational & Enterprise**: ERP, CRM, back-office tools, supply chain/logistics, HRIS, IT/ops consoles, multi-tenant B2B SaaS.
- **Financial & Regulated**: banking, payments, treasury, accounting, trading, insurance, healthcare, legal/compliance platforms.
- **Consumer & Commerce**: mobile apps, marketplaces, e-commerce, social/community, media, booking platforms.
- **Knowledge & Institutional**: educational/LMS platforms, government/public services, universities, institutional portals, documentation hubs.
- **Technical & Specialized**: developer tools, IDEs, analytics/BI workbenches, creative tools, hardware/IoT companion apps.

For uncategorized products, define the product by **core value exchange**, **primary user job**, and **data/interaction posture** rather than forcing an existing label.

---

## 2. Business Objectives & Success Signals

Extract concrete goals from the codebase, docs, or user brief:
- Primary value delivered to the organization and to end users.
- Operational metrics that the interface directly influences (completion speed, error reduction, conversion clarity, audit compliance, self-service resolution).
- Non-negotiable business boundaries (legal disclosures, approval gates, immutable records, SLAs).

---

## 3. Actors, Roles & Permissions

Model every distinct user group affected by the interface:

| Attribute | Questions to Resolve |
| :--- | :--- |
| **Role & Authority** | Who reads, creates, edits, approves, exports, or administers? |
| **Permission Boundaries** | Which actions are hidden vs. visible-but-disabled vs. gated by approval? |
| **Expertise & Frequency** | Daily power user, occasional operator, first-time visitor, or external auditor? |
| **Usage Environment** | Multi-monitor desk, shared terminal, mobile field environment, low-light/outdoor, intermittent connectivity? |

Never flatten multi-role systems into a single generic "user" view when permissions materially change navigation or available actions.

---

## 4. Feature Epistemology (Verified vs. Planned vs. Assumed)

Strictly classify every feature and domain rule before designing around it:

1. **Existing (Verified)**: Confirmed in source code, database schemas, API contracts, routes, or live behavior.
2. **Planned (Authorized)**: Explicitly requested in the current specification or user prompt.
3. **Assumed (Unverified)**: Inferred possibilities not backed by code or user approval.

**Hard Rule**: Never invent business rules, approval hierarchies, pricing models, compliance checks, or backend endpoints. If an assumed rule materially affects the UI, surface it as a concise blocking question before implementation.

---

## 5. Workflows, Data & Constraints

Map the operational reality behind the screens:
- **Core workflows**: Entry trigger → decision points → required inputs → side effects → terminal states (success, partial failure, rollback, escalation).
- **Data characteristics**: Cardinality (5 rows vs. 500,000 rows), update cadence (static, polling, real-time streaming), structural complexity (flat records vs. nested relational entities), sensitivity (PII, financial amounts, confidential documents).
- **Technical & organizational constraints**: Existing backend APIs, pagination/filtering limits, browser/device targets, i18n/RTL requirements, offline resilience, brand guidelines.

---

## 6. Product Context Model Output

For medium-to-large tasks, synthesize findings concisely (using [product-context-template.md](../resources/product-context-template.md) when helpful) covering:
1. Product nature & domain posture
2. Primary actors, roles & permission deltas
3. Core workflows & critical edge/failure states
4. Data volume, latency & sensitivity profile
5. Verified vs. planned scope & explicit constraints
6. Direct implications for layout topology, density, and navigation
