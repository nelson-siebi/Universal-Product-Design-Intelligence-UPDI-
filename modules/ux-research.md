# Module: UX Research

**Parent Skill**: [SKILL.md](../SKILL.md)  
**Primary Stage**: UX Architecture  
**Companion Resource**: [UX/UI Audit Checklist](../resources/ux-ui-audit-checklist.md)

## Purpose

Model user journeys, tasks, mental models, information architecture, navigation, cognitive load, and ergonomic flow so every screen maps cleanly to how users actually think and work.

---

## 1. User Journeys & Task Modeling

Before drawing screens, decompose user work into concrete task loops:
- **Goal**: What outcome is the user trying to achieve?
- **Entry context**: Where did they come from and what information do they already have in mind?
- **Critical path**: Minimum number of decisions and inputs required to complete the task accurately.
- **Interruptions & recovery**: What happens if the user switches tabs, loses connection, makes a typo, or needs to pause and resume?

Optimize the **80% high-frequency path** first; support rare administrative or edge cases without cluttering primary workflows.

---

## 2. Mental Models & Information Architecture (IA)

Align navigation and grouping with the user's domain mental model—never expose raw database tables or internal microservice boundaries directly unless users are technical operators expecting them.

- **Categorization**: Group items by user task or domain entity lifecycle, ensuring categories are mutually exclusive and scannable.
- **Labeling**: Use precise domain vocabulary familiar to target users. Avoid clever marketing terms in operational navigation or ambiguous labels like "Manage" or "Overview" when a concrete noun/verb exists.
- **Hierarchy depth**: Keep navigation shallow enough to avoid disorientation while avoiding flat lists of 20+ ungrouped links.

---

## 3. Navigation Ergonomics

Select navigation patterns strictly from IA depth and switching frequency:
- **Persistent left sidebar**: High-frequency switching across 6+ sections, nested modules, or multi-tenant workspaces (ERP, SaaS, ops tools).
- **Top navigation bar**: Shallow 3–6 primary destinations, editorial/institutional sites, consumer web apps.
- **Bottom tab bar (mobile)**: 3–5 core mobile destinations reachable by thumb.
- **Master-detail / Split view**: Rapid inspection of list items without losing list scroll position or filter context.
- **Contextual sub-navigation (tabs/segmented views)**: Distinct facets of a single entity (e.g., Details, Activity, Permissions) without duplicating top-level chrome.

Always preserve clear **wayfinding**: active location state, breadcrumbs for deep hierarchies (3+ levels), and predictable back/cancel behavior.

---

## 4. Cognitive Load & Friction Reduction

Actively audit every proposed screen for avoidable mental effort:
- **Decision overload**: Limit simultaneous primary choices; provide sensible defaults derived from context when safe.
- **Memory load**: Keep reference data visible while acting on it (e.g., show available balance during a transfer, show filter summary above results) rather than forcing recall across screens.
- **Visual scanning friction**: Align labels, group related fields logically, and separate read-only context from editable controls.
- **Unnecessary steps**: Eliminate confirmation modals for easily reversible low-risk actions; reserve explicit friction (confirmation, typed verification, impact summary) strictly for irreversible or high-consequence actions.

---

## 5. Progressive Disclosure

Reveal complexity only when the user's task requires it:
- **Tier 1 (Always visible)**: Essential identification, current status, primary metrics/content, primary CTA.
- **Tier 2 (On-demand)**: Secondary metadata, advanced filters, bulk controls, inline drawers, expandable details.
- **Tier 3 (Dedicated view/settings)**: Rare configuration, audit logs, destructive administration.

Never hide mandatory task inputs behind collapsed accordions, and never dump Tier 3 controls onto Tier 1 surfaces.

---

## 6. Comparative UX Architecture Check

Before committing to a flow or screen topology:
1. Draft 2–3 distinct structural alternatives (e.g., modal vs. side drawer vs. dedicated page; wizard vs. sectioned form).
2. Compare them on **task steps**, **context retention**, **cognitive load**, **error recovery**, and **mobile/desktop viability**.
3. Select the architecture with the lowest friction for the primary user posture and document the trade-off briefly.
