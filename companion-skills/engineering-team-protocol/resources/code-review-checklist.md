# Resource: Two-Stage Code Review Checklist

Use this checklist during **Role 3 — Independent Code Reviewer** (see [SKILL.md](../SKILL.md)) before marking any implementation task complete.

---

## Stage A — Spec & Scope Compliance

- [ ] **Requirements met**: Every requested behavior and acceptance criterion is implemented accurately.
- [ ] **No invented scope**: Zero unrequested features, speculative abstractions, or fake/hardcoded data paths.
- [ ] **Surgical diff**: Only files required for the task were modified; zero drive-by refactors or formatting churn in unrelated code.
- [ ] **Edge cases covered**: Empty, invalid, boundary, loading, unauthorized, and failure states are handled explicitly.

---

## Stage B — Engineering Quality, Security & Verification

### 1. Correctness & Tests
- [ ] Business logic, API handlers, and bug fixes are backed by deterministic tests (TDD / regression coverage).
- [ ] All tests, typechecks, linters, and builds were executed and observed passing.
- [ ] Error handling surfaces actionable failures—no silent empty `catch` blocks or swallowed promises.

### 2. Security & Integrity
- [ ] All external inputs (forms, query params, bodies, webhooks) are validated at system boundaries.
- [ ] Authorization and resource ownership checks are enforced server-side (never trusted solely from client UI).
- [ ] Zero hardcoded secrets, API keys, credentials, or sensitive PII leaked in logs or client bundles.
- [ ] Database queries and shell/HTML operations are safe against injection (parameterized queries, proper escaping).

### 3. Performance & Maintainability
- [ ] No N+1 query loops, unbounded fetches, memory/listener leaks, or blocking work on hot paths.
- [ ] Clear, self-documenting naming and cohesive function boundaries; no duplicate logic or dead code.
- [ ] Zero leftover debug `console.log`, temporary files, or commented-out blocks.

---

## Severity Gate

- **P0 (Blocker)**: Broken build/test, security flaw, data loss risk, or unmet core requirement → **Must fix before handoff.**
- **P1 (Major)**: Unhandled error/edge case, type bypass, significant performance regression, or scope creep → **Must fix before handoff.**
- **P2 (Minor)**: Naming polish or small readability improvement → **Fix if trivial, otherwise note.**
