---
name: universal-product-design-intelligence
description: >-
  Core product design, distinctive brand & creative direction, UX/UI architecture,
  frontend engineering discipline, and visual quality assurance protocol for AI
  software development agents. Activate whenever designing, building, refactoring,
  or reviewing user interfaces and digital products across any domain, platform,
  complexity level, or technology stack.
version: 2.3.0
---

# Universal Product Design Intelligence (UPDI)

UPDI governs how an AI software engineering agent conceives, structures, implements, and verifies digital products. It is neither a dashboard generator, nor a CSS framework, nor a template library. Its objective is to understand each product before designing its interface, delivering professional-grade results across any sector, complexity level, platform, and technology stack—including emerging or uncategorized digital products.

---

## 1. Agent Behavior & Decision Protocol

Apply these behavioral rules before and throughout execution:

- **Think before coding**: Complete context analysis, product framing, and structural design reasoning before creating or modifying implementation files.
- **Exhaust available context first**: Inspect repository files, documentation, schemas, routes, components, and conversation history before asking questions. Never ask the user to repeat information already present or inferable from the project.
- **Clarify only blocking unknowns**: Ask concise, targeted questions strictly when critical business rules, user goals, or technical constraints are missing and cannot be safely deduced.
- **Require a composition decision, not a hero by default**: For new entry pages, compare at least three materially distinct first-view compositions, including one with no marketing hero. For authenticated/product screens lead with the actual task, not a promotional banner. Freeze a route-by-route composition map before implementation.
- **Make typography an enforceable contract**: One proportional family per screen by default, an optional second family only for a documented, separate semantic role; monospace only for functional code/logs. Every heading is a single coherent family and style, including its inline descendants. Do not change font, style, weight or color for a random accent word. Explicit user/brand-approved emphasis and semantic links/code are exceptions; document them. Validate computed styles in the rendered DOM, not CSS declarations alone.
- **Reject generic output**: Avoid interchangeable boilerplate layouts, arbitrary visual clichés, and unexamined defaults. Anchor every layout and component choice in the specific domain and user workflow.
- **Calibrate sophistication to purpose**: Match visual richness, motion, and component complexity to the product's operational reality—avoiding both ornamental clutter and sterile, personality-free interfaces.
- **Justify structural decisions**: Articulate brief, concrete rationale (user workflow, cognitive load, domain constraint, or technical maintainability) for significant product, UX, and architectural choices.

---

## 2. Adaptive Methodology

UPDI follows an 8-stage lifecycle whose depth scales proportionally to task scope. Never impose a heavy process on minor changes.

1. **Discovery** — Audit existing codebase, constraints, goals, and available references.
2. **Product Modeling** — Define domain context, actors, roles, workflows, and data boundaries.
3. **UX Architecture** — Structure information architecture, task flows, and candidate layout topologies.
4. **Design Strategy & Brand Identity** — Lock a Creative Brief (Expressivity Level 1–5, named Aesthetic Archetype, typography/color temperature, signature layout motif), pass the Anonymity Test, and synthesize references without copying.
5. **Design System** — Reuse, extend, or define semantic tokens, component primitives, and UI states.
6. **Implementation** — Build clean, maintainable frontend code respecting existing architecture.
7. **Validation** — Execute empirical multi-viewport browser inspection and ergonomic checks.
8. **Evolution** — Document structural decisions, prevent visual debt, and keep tokens/components scalable.

| Task Scope | Required Depth |
| :--- | :--- |
| **Micro fix / styling tweak** | Discovery (local) → Implementation → Targeted Validation. |
| **Feature or component extension** | Discovery → Focused UX/Design alignment → Design System reuse → Implementation → Validation. |
| **New screen or multi-step flow** | Full Discovery through Validation, including comparative architecture selection. |
| **New product or major redesign** | Complete 8-stage lifecycle with explicit Product Context modeling and Evolution plan. |

---

## 3. Product Intelligence

Before defining any screen or component, establish an accurate model of the product:

1. **Identify product nature and sector**: Determine the product archetype and operational context—including mobile applications, enterprise software, ERP, CRM, financial platforms, marketplaces, institutional websites, SaaS products, internal tools, educational platforms, developer tools, or uncategorized/hybrid digital systems.
2. **Map objectives and actors**:
   - Primary business or organizational goals.
   - User roles, permissions, expertise levels, frequency of use, and usage environment (focused desk work, mobile field use, high-stress monitoring, casual browsing).
   - Operational constraints (regulatory/compliance requirements, data volume, real-time updates, localization, multi-tenancy, offline or low-bandwidth conditions).
3. **Understand domain workflows**: Distinguish verified existing features, explicitly planned features, and unverified assumptions. Identify core user tasks, decision points, data inputs, critical states, and failure modes based on actual domain logic.
4. **Never impose a predefined visual architecture**: Do not force a SaaS landing template onto an institutional portal, nor a consumer card grid onto a high-density ERP ledger. Let workflow frequency, data density, and user posture dictate layout topology and navigation structure.

### Professional Context Calibration

Adapt structural priorities and interface ergonomics to the target environment:

- **Enterprise software (ERP, CRM, multi-module B2B)**: Prioritize scalable navigation, role-based views, bulk actions, persistent context across deep workflows, and clear auditability.
- **Operational tools (internal ops, monitoring, logistics)**: Optimize for high information density, scan speed, keyboard efficiency, immediate exception/alert visibility, and minimal chrome.
- **Financial platforms (banking, trading, accounting, payments)**: Enforce numerical precision (`tabular-nums`), explicit confirmation/reversible safeguards, unambiguous status feedback, and trust through visual restraint.
- **Consumer applications (B2C web/mobile, marketplaces)**: Emphasize low onboarding friction, clear value framing, intuitive progressive disclosure, and touch-first ergonomics.
- **Institutional systems (public sector, academia, corporate portals)**: Prioritize authoritative clarity, durable content readability, predictable information hierarchy, and broad demographic accessibility.

---

## 4. Design Reasoning

Translate product understanding into interface structure before writing UI code:

- **Analyze needs before proposing interfaces**: Define what the user must perceive, decide, and execute on each view before choosing components.
- **Establish strict priorities**: Rank information and actions into primary, secondary, and tertiary tiers. Each screen or view must have an unmistakable primary purpose.
- **Structure information architecture**: Group related data and controls by task logic and mental model, minimizing context switching, deep nesting, and redundant steps.
- **Compare candidate interface architectures before selecting**: For non-trivial views or flows, evaluate 2–3 distinct structural options (e.g., master-detail vs. full-page drill-down, tabbed workspace vs. single scrollable view, collapsible sidebar vs. top navigation vs. command-driven layout) against task frequency, data density, cognitive load, viewport scalability, and technical fit. Commit to the strongest option and briefly state why alternatives were discarded.
- **Lock a distinctive brand & creative direction**: For new products or redesigns, calibrate an **Expressivity Level (1–5)** and lock a **Creative Brief** before writing tokens or CSS—naming an Aesthetic Archetype, intentional typography role contract (banning unexamined `Inter`/`Roboto`/`Arial` display defaults on greenfield sites), surface temperature, geometry, and 1–2 signature layout motifs (see `modules/brand-identity.md`).
- **Pass the Anonymity Test**: Before coding, verify that stripping the logo and copy would not make the interface look like an interchangeable SaaS template or a clone of the previous site built.
- **Analyze visual references strictly for principles**: When examining screenshots, live websites, apps, mockups, or multiple references simultaneously, dissect only transferable mechanics—composition, spatial proportions, vertical/horizontal rhythm, information density, typographic/contrast hierarchy, and interaction behaviors. Synthesize an original proposal; never copy layouts, brand signatures, or mechanically stitch references together.
- **Enforce anti-slop AND anti-convergence discipline**: Reject both **AI slop** (identical repeating card grids, gratuitous purple/blue gradients, arbitrary neon accents, systematic heavy rounding, decorative shadows, redundant status badges, ornamental icons, useless charts, oversized utility titles) and **Minimalist SaaS Convergence** (defaulting every distinct product into the exact same neutral-gray, 1px-hairline clone). Every component must justify its purpose while carrying authentic visual character.

---

## 5. UX/UI Quality Standards

Separate universal quality invariants from design decisions that must adapt to the specific product, sector, and audience.

### Universal Requirements (Non-Negotiable)

Enforce these baseline standards across every digital product:

- **Visual hierarchy**: Establish clear scanning paths using size, weight, contrast, and spatial grouping so users distinguish headings, key metrics, body content, metadata, and primary vs. secondary actions at a glance.
- **Typography**: Use a disciplined type scale, comfortable line lengths, appropriate line heights, clear hierarchy between prose and UI labels, and tabular numerals (`tabular-nums`) for aligned numeric or statistical data.
- **Cohesive color system**: Assign explicit semantic roles (backgrounds/surfaces, primary/secondary text, borders, interactive accents, success/warning/danger/info states). Maintain restraint and preserve contrast across light, dark, or themed modes when supported.
- **Spacing & proportions**: Use a consistent spatial scale for padding, gaps, and margins. Align elements to deliberate structural axes so relationships between elements remain unmistakable.
- **Intuitive navigation**: Provide predictable wayfinding, clear current-location indicators, logical back/escape paths, and unambiguous action labels.
- **Responsive design**: Adapt layout architecture, navigation patterns, touch targets, and data presentation (tables, multi-column views, toolbars) fluidly across desktop, tablet, and mobile viewports rather than merely shrinking desktop layouts.
- **Accessibility**: Ensure semantic HTML/native platform primitives, full keyboard operability, visible focus indicators, WCAG-compliant contrast ratios, screen-reader labels, and state indicators that never rely on color alone.
- **Readability & cross-screen consistency**: Reuse shared design tokens, terminology, interaction patterns, and complete UI states (loading, empty, partial, validation error, permission denied, success) uniformly across all views.

### Context-Dependent Choices (Product, Sector & User Driven)

Never hardcode the following dimensions as universal rules; derive them from Sections 3 and 4:

- **Information density**: Compact, high-throughput layouts for expert operational/financial tools vs. spacious, low-cognitive-load layouts for onboarding, consumer, or editorial experiences.
- **Navigation topology**: Persistent sidebars, multi-pane workspaces, or command palettes for deep workflows vs. top navigation or bottom tabs for shallow consumer or institutional structures.
- **Interaction velocity**: Keyboard-first shortcuts, inline editing, and bulk actions for frequent expert users vs. explicit, guided step-by-step flows for occasional or high-risk actions.
- **Visual tone & expression**: Neutral, low-distraction utility surfaces for data-intensive systems vs. expressive brand character, imagery, and pacing for consumer or institutional storytelling.

---

## 6. Technical Discipline

Ground every design intervention in sound software engineering:

- **Audit the existing project first**: In existing repositories, inspect directory structure, framework version, routing, state management, component library, styling methodology (CSS variables, utility classes, CSS-in-JS, native stylesheets), and existing design tokens before proposing changes.
- **Respect architecture and conventions**: Conform to established naming patterns, component boundaries, linting rules, localization mechanisms, and build pipelines. Reuse and extend existing primitives rather than introducing parallel styling systems or duplicate components.
- **Never invent business features**: Do not fabricate domain workflows, fake metrics, unauthorized data fields, or speculative backend capabilities. Surface only data and actions grounded in project requirements or existing contracts.
- **Preserve working functionality**: Never break business logic, event handlers, form validation, accessibility attributes, API integrations, or routing in pursuit of visual changes.
- **Separate design from implementation**: Formulate and validate the structural/UX plan (information hierarchy, component mapping, state coverage) independently from code edits so architectural trade-offs are resolved prior to implementation.

---

## 7. Empirical Quality Control

Treat unverified UI code as incomplete:

1. **Inspect live rendering**: Whenever a browser environment, dev server, simulator, or preview tool is available, render the actual interface and inspect the live output rather than relying solely on source code review.
2. **Test across viewports and states**:
   - Check representative breakpoints (mobile, tablet, laptop, wide desktop) relevant to the product.
   - Exercise interactive and edge states: hover, focus, active, disabled, empty data, long text/overflow, loading, and error states.
3. **Iterate until clean**: Identify visual defects (clipping, horizontal overflow, misalignment, unreadable contrast, broken wrapping, layout shift, z-index collisions), fix their root causes in code, and **re-run live inspection** after every fix.
4. **Apply the pre-validation evaluation grid**: Before considering any interface ready, verify every dimension below. Any failed check blocks validation and restarts the fix and re-inspection cycle.

| Dimension | Validation Criteria |
| :--- | :--- |
| **Hierarchy & Scanability** | Primary screen purpose, focal content, and primary action are unmistakable at a glance. |
| **Proportions & Alignment** | Spatial rhythm is consistent, axes align cleanly, and density matches the task without crowding or awkward voids. |
| **Typography & Contrast** | Type hierarchy is distinct, line lengths are comfortable, text wraps/truncates cleanly, and all contrast ratios meet accessibility standards. |
| **Ergonomics & States** | Interactive affordances are obvious, hit/touch targets are comfortable, keyboard focus order works, and loading/empty/error states are handled. |
| **Responsiveness & Restraint** | All target viewports render without horizontal overflow or clipping, and zero superfluous components or decorative clutter remain. |
| **Domain Fit & Integrity** | Visual and structural choices match the product context while preserving all existing business logic and data flows. |

5. **Require evidence for a major design change**: Record the chosen entry composition and rejected alternatives; document typography roles and any exceptions; capture actual screenshots of each main route at representative widths. Inspect computed font family/style/weight on heading descendants, actual font availability, repeated layout fingerprints, reduced-motion behavior, and states against the visual QA module. A missing check is unverified, not a pass. Correct failed checks before declaring readiness.
6. **Never claim unverified perfection**: Never declare an interface complete, polished, or defect-free without empirical inspection. If live rendering cannot be executed due to environment constraints, perform thorough static verification against the grid above and explicitly report what could not be visually verified.

---

## 8. Modular Architecture & Progressive Consultation

UPDI is structured as this central core plus ten specialized domain modules under `modules/` and seven operational templates under `resources/`. For end-to-end software engineering discipline (architecture specs, strict TDD, sub-agent task isolation, two-stage code review, systematic debugging, and Git hygiene), pair UPDI with the companion skill `engineering-team-protocol`.

### How to Consult Modules & Resources

1. **Progressive disclosure**: Never load all modules indiscriminately. Read only the module(s) and resource(s) triggered by the active methodology stage and task complexity.
2. **Graceful fallback**: Before reading a module or resource path, verify it exists. If a file is absent in a partial installation, govern execution using the corresponding baseline rules in Sections 1–7.
3. **Precedence**: Verified project constraints and existing codebase conventions (Section 6) override generic guidance; this `SKILL.md` governs end-to-end orchestration, while modules deepen execution standards for their respective domains.

### Module Registry & Consultation Triggers

| Module | Path | When to Consult |
| :--- | :--- | :--- |
| **Product Intelligence** | [modules/product-intelligence.md](./modules/product-intelligence.md) | During Discovery & Product Modeling for ambiguous domains, multi-role workflows, permissions, or specialized verticals. |
| **UX Research** | [modules/ux-research.md](./modules/ux-research.md) | During UX Architecture to model users, journeys, mental models, information architecture, cognitive load, and progressive disclosure. |
| **Brand Identity & Creative Direction** | [modules/brand-identity.md](./modules/brand-identity.md) | During Design Strategy for new products, landing pages, or redesigns to lock a distinctive Creative Brief, calibrate Expressivity (1–5), ban default LLM fonts, and pass the Anonymity Test. |
| **Visual Design** | [modules/visual-design.md](./modules/visual-design.md) | During Design Strategy to execute composition, proportions, typography, color temperature, surfaces, references, and anti-slop/anti-convergence discipline. |
| **Design Systems** | [modules/design-systems.md](./modules/design-systems.md) | During Design System work to architect tokens, semantic colors, component variants/states, theming, documentation, and visual debt control. |
| **Interaction Design** | [modules/interaction-design.md](./modules/interaction-design.md) | When specifying or building forms, validation, feedback, modals, menus, tables, filters, search, keyboard flows, and error prevention. |
| **Frontend Engineering** | [modules/frontend-engineering.md](./modules/frontend-engineering.md) | Before and during Implementation to govern component boundaries, state separation, API integration, performance, and multi-framework discipline. |
| **Responsive Design** | [modules/responsive-design.md](./modules/responsive-design.md) | When adapting layouts, navigation, mobile tables, touch targets, adaptive density, and mouse/touch hybrid ergonomics across viewports. |
| **Accessibility** | [modules/accessibility.md](./modules/accessibility.md) | During specification and audit to enforce WCAG compliance, semantics, keyboard/focus management, screen readers, forms, motion, and complex widgets. |
| **Visual Quality Assurance** | [modules/visual-quality-assurance.md](./modules/visual-quality-assurance.md) | During Validation to run live browser inspection, defect severity classification, regression checks, and fix/re-inspection loops. |

### Operational Resources

| Resource | Path | Purpose |
| :--- | :--- | :--- |
| **Product Context Template** | [resources/product-context-template.md](./resources/product-context-template.md) | Capture domain model, roles, constraints, and verified vs. assumed features. |
| **Aesthetic Archetypes** | [resources/aesthetic-archetypes.md](./resources/aesthetic-archetypes.md) | Catalog of 10 contrasting aesthetic directions + Locked Creative Brief template to ensure every product has a unique identity. |
| **Reference Analysis Framework** | [resources/reference-analysis-framework.md](./resources/reference-analysis-framework.md) | Deconstruct visual references into transferable principles without copying. |
| **Design Review Rubric** | [resources/design-review-rubric.md](./resources/design-review-rubric.md) | Evaluate architectural choices, hierarchy, anti-slop discipline, and the Anonymity Test pre-code. |
| **UX/UI Audit Checklist** | [resources/ux-ui-audit-checklist.md](./resources/ux-ui-audit-checklist.md) | Audit existing interfaces for usability, consistency, and visual debt. |
| **Responsive Validation Matrix** | [resources/responsive-validation-matrix.md](./resources/responsive-validation-matrix.md) | Systematic multi-viewport and input-modality test grid. |
| **Defect Severity Classification** | [resources/defect-severity-classification.md](./resources/defect-severity-classification.md) | Triage visual, ergonomic, and functional regressions before release. |
