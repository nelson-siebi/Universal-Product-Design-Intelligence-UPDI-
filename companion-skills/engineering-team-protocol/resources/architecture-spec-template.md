# Resource: Architecture Spec Template

Use this concise template during **Role 1 — Staff Architect** (see [SKILL.md](../SKILL.md)) before implementing any non-trivial feature, API, or system change.

---

```markdown
## Technical Architecture Spec: [Feature / System Name]

### 1. Goal & Explicit Non-Goals
- **Goal**: [Concrete user/system outcome to achieve]
- **Non-Goals**: [What is explicitly out of scope to prevent bloat]
- **Assumptions**: [Any explicit assumptions verified or awaiting confirmation]

### 2. Codebase Impact & Boundaries
- **Files to modify**: `[path/to/file]` — [why]
- **New files to create**: `[path/to/new-file]` — [responsibility]
- **Existing primitives reused**: [Existing services, hooks, UI components, utilities]

### 3. Data Models & Contracts
- **Schema / Types**: [Input/output shapes, DB fields, validation rules]
- **API / Events**: [Endpoints, status codes, error payloads, auth/ownership checks]
- **State ownership**: [Server cache vs. URL state vs. local component state]

### 4. Failure Modes & Security
- **Edge cases**: [Empty, invalid input, duplicate submission, timeout, offline]
- **Auth & validation**: [Server-side authorization rules, sanitization, rate/size bounds]

### 5. Architectural Trade-Offs
- **Chosen approach**: [Brief rationale]
- **Rejected alternative(s)**: [What was considered and why it was discarded]

### 6. Ordered Task Plan (Independently Verifiable Slices)
1. [Task 1] — Verification: `[exact test/build command]`
2. [Task 2] — Verification: `[exact test/build command]`
3. [Task 3] — Verification: `[exact test/build command]`
```
