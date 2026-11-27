# Module: Frontend Engineering

**Parent Skill**: [SKILL.md](../SKILL.md)  
**Primary Stage**: Implementation  
**Companion Resource**: [UX/UI Audit Checklist](../resources/ux-ui-audit-checklist.md)

## Purpose

Translate UX/UI specifications into clean, maintainable, performant frontend code while strictly respecting existing project architecture, framework conventions, API contracts, and business logic.

---

## 1. Existing Codebase Audit (Mandatory Pre-Code Step)

Before creating or editing any UI file in an existing repository, inspect:
- **Framework & runtime**: React, Vue, Angular, Svelte, Next.js, Nuxt, Laravel Blade/Livewire, Django/Jinja, Rails, Flutter, React Native, SwiftUI, Jetpack Compose, or vanilla HTML/CSS/JS.
- **Styling system**: CSS custom properties, CSS Modules, Tailwind CSS, SCSS, styled-components/Emotion, UI kit theme configs. Never introduce a second competing styling stack.
- **Project structure & conventions**: Folder layout, file/component naming, TypeScript/type strictness, linting/formatting config, i18n/translation wrappers, routing, and build scripts.
- **Existing primitives**: Reuse established buttons, inputs, tables, modals, hooks, and utilities before creating new components.

---

## 2. Component Architecture & Separation of Concerns

- **Clear boundaries**: Separate presentational/UI primitives (stateless or minimal local UI state), feature containers (data fetching, orchestration, permissions), and domain/business logic (formatting, validation, API clients).
- **Reusability without premature abstraction**: Extract a shared component when a pattern genuinely repeats or represents a core design system primitive—avoid over-abstracted wrappers used once.
- **Explicit contracts**: Keep props/inputs strongly typed (when using TypeScript/typed frameworks), predictable, and minimal. Avoid leaking raw backend DTOs into generic UI primitives.

---

## 3. State Management & API Integrity

- **Right-sized state**: Keep ephemeral UI state (dropdown open, tab selection, hover) local; keep shareable view state (filters, pagination, search query) URL-driven when appropriate; use existing global stores or server-cache libraries (React Query, SWR, Pinia, NgRx, etc.) for remote data.
- **API & business logic fidelity**:
  - Never fabricate mock endpoints, fake metrics, or speculative fields in production code.
  - Handle loading, empty, error, partial-data, and unauthorized responses explicitly against real API contracts.
  - Preserve existing form validation, authentication guards, analytics hooks, and error boundaries during UI refactors.

---

## 4. Performance & Rendering Discipline

- **Avoid layout shift (CLS)**: Reserve explicit dimensions/aspect ratios for images, icons, skeletons, and async banners.
- **Control rendering cost**: Virtualize large lists/tables when dataset size requires it, debounce expensive search/filter queries, lazy-load heavy secondary views or charts, and avoid unnecessary re-renders in high-frequency views.
- **Clean CSS**: Use semantic tokens and predictable layout primitives (Flexbox, CSS Grid, logical properties where RTL applies). Avoid brittle magic-number `z-index` wars, absolute-positioning hacks for normal flow, and `!important` overrides.

---

## 5. Maintainability & Multi-Framework Neutrality

- Write idiomatic code for the project's native framework rather than forcing patterns from another ecosystem (e.g., do not force React idioms into Vue, Angular, Blade, or SwiftUI).
- Verify that builds, type-checks, and existing automated tests pass after UI modifications.
