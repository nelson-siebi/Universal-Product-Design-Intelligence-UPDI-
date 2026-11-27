# Resource: Product Context Template

Use this template during **Discovery** and **Product Modeling** (see [product-intelligence.md](../modules/product-intelligence.md)) to capture verified domain facts before proposing UI architecture. Omit empty sections on small tasks.

---

## 1. Product Identity
- **Product Name**:
- **Category / Archetype**: *(e.g., ERP, Financial Platform, Consumer Mobile App, Marketplace, Institutional Portal, Developer Tool, Hybrid)*
- **Sector / Industry**:
- **Core Value Exchange**: *(1–2 sentences explaining what the product enables)*

## 2. Actors, Roles & Permissions
| Role | Usage Frequency | Expertise Level | Primary Environment | Key Permission Boundaries |
| :--- | :--- | :--- | :--- | :--- |
| | | | | |

## 3. Core Workflows & Critical States
- **Primary Workflow(s)**: *(Trigger → Steps → Expected Outcome)*
- **High-Risk / Irreversible Actions**:
- **Critical Failure / Edge States**: *(Network failure, permission denial, empty datasets, conflicting edits)*

## 4. Data & Technical Profile
- **Data Scale & Structure**: *(Row counts, nesting, real-time vs. static, numeric/financial precision needs)*
- **Existing Stack & Conventions**: *(Framework, styling system, existing design tokens/components, API constraints)*
- **Target Devices & Constraints**: *(Mobile/desktop priority, accessibility level, localization/RTL, offline/low-bandwidth)*

## 5. Feature Epistemology
- **Verified Existing Features**: *(Confirmed in codebase/API)*
- **Authorized Planned Scope**: *(Explicitly requested in current task)*
- **Open Assumptions / Blocking Questions**: *(Only items that cannot be inferred safely)*

## 6. Direct Design Implications
- **Target Information Density**: *(Compact / Balanced / Spacious)*
- **Navigation Posture**: *(Sidebar / Top bar / Bottom tabs / Master-detail / Command-driven)*
- **Visual Tone**: *(Utilitarian / Authoritative / Editorial / Expressive)*
