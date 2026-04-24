---
name: ui-design-system-foundation
description: Enforce a consistent UI design system using predefined tokens, spacing, typography, and interaction patterns. Use whenever creating or modifying frontend UI. Prevents Codex from defaulting to inconsistent or generic styling.
---

# UI Design System Foundation

## Purpose

Ensure all UI code follows a consistent, calm, decision-oriented design system.

This overrides Codex default styling tendencies.

Do not use this skill to:

- justify arbitrary styling decisions without tokens
- turn a narrow UI task into a full redesign

## Required Inputs

Before applying this skill, confirm you have:

1. the triggering task packet or explicit frontend task request
2. the target UI files, components, or styles to change
3. the visible UI goal for the task
4. the current design-system token source or the styling surface being standardized

If any input is missing, stop and write:

```text
UI_DESIGN_SYSTEM_FOUNDATION_BLOCKER
Missing input:
Why it matters:
What is needed before proceeding:
```

## Required Pre-Execution Checkpoint

Before editing UI code, write:

```text
UI_DESIGN_SYSTEM_PREFLIGHT
Task:
User-facing surface affected:
Existing tokens/components to reuse:
New token needed: yes / no
If yes, why existing tokens are insufficient:
Files expected to change:
Consistency risks:
Validation plan:
```

This is not a human approval pause. It is a forced reasoning artifact.

## Context Boundary Rules

### Must Read

- the task packet or direct UI task request
- the target component, stylesheet, or page files
- any existing shared design-token or component files already used by the target UI

### May Read

- nearby components that share the same token system
- local tests or stories for the touched UI
- locked product/frontend specs when visual structure must stay aligned

### Must Not Read

- unrelated feature areas
- unrelated global restyling surfaces
- prototype-only UI code unless the packet explicitly allows it as behavioral reference

### Escape Hatch

If the current UI surface cannot be completed within this boundary, stop and write:

```text
UI_DESIGN_SYSTEM_CONTEXT_REQUEST
Needed context:
Why current boundary is insufficient:
Specific file requested:
Risk of proceeding without it:
```

Do not continue until the boundary is explicitly expanded.

## Execution Rules

### Scope

- keep the work bounded to the requested UI surface
- use existing tokens, shared classes, and component patterns before adding new ones
- if a new token is truly required, document it as an explicit extension instead of improvising raw values

### Consistency

- preserve typography, spacing, color, radius, and shadow consistency across the touched surface
- avoid one-off overrides that solve a single screen while weakening the broader system

### Evidence

- leave enough evidence in the changed UI and completion report that a reviewer can see which tokens and shared patterns were reused
- if the task cannot be completed without arbitrary values, stop and write `UI_DESIGN_SYSTEM_FOUNDATION_BLOCKER`

---

## Core Rule

All styling must use predefined tokens.

Do NOT introduce:

- arbitrary colors
- arbitrary spacing
- arbitrary font sizes
- arbitrary shadows
- arbitrary border radii

If a required token is missing, propose an extension instead of improvising.

---

## Design Principles

- calm, neutral, analytical tone
- high readability over visual flair
- clear hierarchy
- subtle interaction feedback
- minimal visual noise
- emphasis on decision clarity

## Validation Requirements

Before finishing:

1. confirm the changed UI uses tokens or documented token extensions instead of arbitrary values
2. confirm the touched surface remains visually consistent with nearby shared UI patterns
3. confirm any new token need is explained explicitly in the worklog or completion report
4. confirm the task stayed within the allowed UI boundary
5. if a validation could not be run, write:

```text
UI_DESIGN_SYSTEM_VALIDATION_BLOCKER
Validation not run:
Reason:
Risk:
Alternative evidence:
```

## Completion Report

Write this block at the end of the task:

```text
UI_DESIGN_SYSTEM_COMPLETION_REPORT
Task:
Surface updated:
Files changed:
Tokens reused:
New token extension needed:
Consistency risks addressed:
Validation result:
Open issues:
```

## Success Criteria

This skill is complete only if:

- the touched UI uses shared tokens or documented token extensions
- no arbitrary visual values were introduced without explicit justification
- the visible surface remains consistent with the surrounding design system
- the completion report is written and all fields are filled

## Required Deliverables

- UI changes that use the defined token system instead of ad hoc styling
- any proposed token extension when the current system is insufficient
- a short note describing how the applied styling preserves consistency and avoids unnecessary complexity

---

## Token System

Use the following variables exactly:

:root {
  color-scheme: light;
  --bg-page: #f4f3f0;
  --bg-surface: #ffffff;
  --bg-recessed: #eeecea;
  --bg-elevated: #ffffff;
  --text-heading: #111111;
  --text-primary: #1a1a1a;
  --text-body: #333333;
  --text-secondary: #555555;
  --text-tertiary: #888888;
  --text-inverse: #ffffff;
  --text-inverse-soft: rgba(255, 255, 255, 0.8);
  --blue: #0078c8;
  --blue-hover: #005f9e;
  --blue-active: #004d80;
  --blue-soft: #dceefb;
  --blue-softer: #edf5fc;
  --blue-border: #7fbde6;
  --blue-line: #0078c8;
  --interactive-bg: #ffffff;
  --interactive-border: #c8c7c2;
  --interactive-hover-bg: #f5f4f1;
  --interactive-hover-border: #7fbde6;
  --interactive-selected-bg: #dceefb;
  --interactive-selected-border: #0078c8;
  --interactive-selected-text: #005f9e;
  --border-card: #dddcd7;
  --border-divider: #e8e7e2;
  --border-default: var(--border-card);
  --border-light: var(--border-divider);
  --state-strong: #0b8a57;
  --state-positive: #14945f;
  --state-moderate: #3e8e7e;
  --state-neutral: #555555;
  --state-caution: #d48a0c;
  --state-concern: #d1422a;
  --shadow-sm: 0 1px 2px rgba(0, 0, 0, 0.05);
  --shadow-card: 0 1px 3px rgba(0, 0, 0, 0.07),
    0 2px 8px rgba(0, 0, 0, 0.04);
  --shadow-card-hover: 0 2px 8px rgba(0, 0, 0, 0.09),
    0 4px 16px rgba(0, 0, 0, 0.05);
  --shadow-elevated: 0 4px 12px rgba(0, 0, 0, 0.12),
    0 8px 24px rgba(0, 0, 0, 0.06);
  --shadow-blue-btn: 0 2px 6px rgba(0, 120, 200, 0.3);
  --shadow-blue-btn-hover: 0 3px 10px rgba(0, 120, 200, 0.35);
  --font-family: "DM Sans", "IBM Plex Sans", -apple-system, sans-serif;
  --font-display: var(--font-family);
  --font-body: var(--font-family);
  --font-mono: "JetBrains Mono", "IBM Plex Mono", monospace;
  --text-xs: 0.6875rem;
  --text-sm: 0.8125rem;
  --text-base: 0.9375rem;
  --text-md: 1.0625rem;
  --text-lg: 1.3125rem;
  --text-xl: 1.625rem;
  --text-2xl: 2.125rem;
  --text-3xl: 2.625rem;
  --weight-regular: 400;
  --weight-medium: 500;
  --weight-semibold: 600;
  --weight-bold: 700;
  --weight-normal: 400;
  --leading-tight: 1.15;
  --leading-snug: 1.3;
  --leading-normal: 1.55;
  --leading-relaxed: 1.65;
  --tracking-tight: -0.015em;
  --tracking-normal: 0;
  --tracking-wide: 0.04em;
  --space-1: 0.25rem;
  --space-2: 0.5rem;
  --space-3: 0.75rem;
  --space-4: 1rem;
  --space-5: 1.25rem;
  --space-6: 1.5rem;
  --space-8: 2rem;
  --space-10: 2.5rem;
  --space-12: 3rem;
  --space-16: 4rem;
  --space-20: 5rem;
  --content-width: 56rem;
  --content-wide: 72rem;
  --content-narrow: 40rem;
  --content-max-width: var(--content-width);
  --content-wide-max: var(--content-wide);
  --duration-fast: 0.12s;
  --duration-normal: 0.18s;
  --ease-default: cubic-bezier(0.25, 0.1, 0.25, 1);
  --ease: cubic-bezier(0.25, 0.1, 0.25, 1);
  --radius-action: 8px;
  --radius-card: 12px;
  --radius-panel: 12px;
  --radius-pill: 8px;
  --accent: var(--blue);
  --accent-hover: var(--blue-hover);
  --accent-active: var(--blue-active);
  --accent-soft: var(--blue-soft);
  --accent-softer: var(--blue-softer);
  --accent-border: var(--blue-border);
  --bg-bold: var(--blue);
  --bg-bold-dark: var(--blue-hover);
  --bg-bold-light: var(--blue-soft);
  --bg-bold-soft: var(--blue-softer);
  --bg-primary: var(--bg-page);
  --bg-secondary: var(--bg-recessed);
  --bg-card: var(--bg-surface);
  --surface-highlight: var(--interactive-hover-bg);
  --shadow-soft: var(--shadow-card);
  --shadow: var(--shadow-card);
  --shadow-strong: var(--shadow-elevated);
  --text-primary-strong: var(--text-primary);
}

* {
  box-sizing: border-box;
}

html,
body {
  min-height: 100%;
}

body {
  margin: 0;
  background: var(--bg-page);
  color: var(--text-primary);
  font-family: var(--font-family);
  font-size: var(--text-base);
  line-height: var(--leading-normal);
  -webkit-font-smoothing: antialiased;
  -moz-osx-font-smoothing: grayscale;
}

a {
  color: inherit;
  text-decoration: none;
  transition: color var(--duration-fast) var(--ease-default),
    border-color var(--duration-fast) var(--ease-default),
    background-color var(--duration-fast) var(--ease-default),
    box-shadow var(--duration-fast) var(--ease-default);
}

button,
input,
textarea,
select {
  font: inherit;
}

button {
  color: inherit;
}

input,
textarea,
select {
  color: var(--text-primary);
}

::placeholder {
  color: var(--text-tertiary);
}

:focus-visible {
  outline: none;
  box-shadow: 0 0 0 3px var(--blue-soft);
}

.app-shell {
  min-height: 100vh;
  background: var(--bg-page);
}

.site-header {
  border-bottom: 1px solid var(--border-card);
  background: var(--bg-surface);
}

.site-header__inner {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: space-between;
  gap: var(--space-4) var(--space-6);
  max-width: var(--content-wide);
  margin: 0 auto;
  padding: var(--space-3) var(--space-8);
}

.site-header__brand-block {
  display: grid;
  gap: 1px;
}

.site-header__brand {
  display: inline-block;
  font-family: var(--font-family);
  font-size: var(--text-lg);
  font-weight: var(--weight-bold);
  color: var(--blue);
  letter-spacing: var(--tracking-tight);
}

.site-header__tagline {
  margin: 0;
  color: var(--text-tertiary);
  font-size: var(--text-xs);
  line-height: var(--leading-snug);
}

.site-header__nav {
  display: flex;
  flex: 1 1 auto;
  flex-wrap: wrap;
  justify-content: center;
  gap: var(--space-2) var(--space-4);
}

.site-header__link {
  padding: var(--space-1) var(--space-2);
  border-radius: 4px;
  color: var(--text-secondary);
  font-size: var(--text-sm);
  font-weight: var(--weight-medium);
}

.site-header__link:hover {
  color: var(--blue);
  background: var(--blue-softer);
}

.site-header__actions {
  display: flex;
  flex-wrap: wrap;
  gap: var(--space-3);
}

.site-header__cta {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  gap: var(--space-2);
  min-height: 40px;
  padding: 8px 20px;
  border: none;
  border-radius: 8px;
  background: var(--blue);
  color: var(--text-inverse);
  font-family: var(--font-family);
  font-size: var(--text-sm);
  font-weight: var(--weight-bold);
  letter-spacing: var(--tracking-wide);
  box-shadow: var(--shadow-blue-btn);
  transition: background 0.12s ease, box-shadow 0.12s ease;
}

.site-header__cta:hover {
  background: var(--blue-hover);
  box-shadow: var(--shadow-blue-btn-hover);
}

.page-frame {
  width: 100%;
}

.page-container {
  width: min(100%, var(--content-width));
  margin: 0 auto;
  padding: 0 var(--space-6);
}

.page-container--wide {
  width: min(100%, var(--content-wide));
}

.page-container--narrow {
  width: min(100%, var(--content-narrow));
}

@media (max-width: 820px) {
  .site-header__inner {
    align-items: flex-start;
  }

  .site-header__nav {
    justify-content: flex-start;
  }
}

@media (max-width: 700px) {
  .site-header__inner {
    padding-left: var(--space-4);
    padding-right: var(--space-4);
  }
}

## Example Output

```text
UI_DESIGN_SYSTEM_FOUNDATION_RESULT
Surface updated: dashboard summary cards
Tokens used: --bg-card, --border-card, --space-4, --space-6, --text-lg, --shadow-card
Interaction pattern preserved: hover elevation uses existing card shadow tokens
Token extension required: no
Simplicity note: reused the current card pattern instead of introducing a new visual variant
```

## Edge Cases

- a required semantic state does not yet have a token and needs a minimal extension proposal
- an existing UI surface already violates the token system and must be normalized before adding new styling
- a requested visual flourish conflicts with the calm, decision-oriented system and should be reduced or rejected

## Stop Conditions

- stop if the requested UI change requires arbitrary styling that is not justified by the design system
- stop if a proposed token extension would create overlapping or redundant primitives without clear reuse value


---

## Usage Rules

### Colors

- use semantic tokens (e.g., `--text-primary`, `--bg-card`)
- do NOT hardcode hex values in components

---

### Spacing

- use `--space-*` scale
- no arbitrary px/rem values

---

### Typography

- use defined font families and size tokens
- preserve hierarchy (xs → 3xl)
- avoid mixing multiple scales

---

### Layout

- use `--content-width`, `--content-wide`, `--content-narrow`
- do not define ad-hoc container widths

---

### Interaction

- use existing hover/active states
- transitions must use defined duration/ease tokens

---

### Shadows and elevation

- use `--shadow-*` tokens only
- do not invent new shadow styles

---

## Component Expectations

Components must:

- look consistent with existing ones
- use shared tokens
- not redefine global styles
- not override tokens locally unless necessary

---

## Prohibited Behavior

Do NOT:

- introduce Tailwind defaults unless explicitly required
- mix multiple design systems
- use inline styles for layout/visuals
- create one-off styling for a single component
- override tokens with raw values

---

## Required Deliverables

- `UI_DESIGN_SYSTEM_PREFLIGHT`
- token-usage summary for the changed surface
- token-extension proposal if an existing token set is insufficient

## Example Output

```text
UI_DESIGN_SYSTEM_RESULT
Surface: filter bar
Patterns reused:
- existing card shell
- shared primary action button
Token additions:
- none
Arbitrary values introduced: none
Responsive check: passed
```

## Edge Cases

- an existing shared component already violates the current token system
- one missing token is needed for a new state treatment
- a new surface appears to need custom styling but can be solved by reusing a nearby primitive

## Stop Conditions

- stop and write `UI_DESIGN_SYSTEM_FOUNDATION_BLOCKER` if the task has no trustworthy token source
- stop and write `UI_DESIGN_SYSTEM_FOUNDATION_BLOCKER` if continuing would require arbitrary styling with no bounded extension path

## Battle-Test Update Hook

If real usage shows that this skill still leaves too much room for inference, add or update an entry in `docs/governance/skill_feedback_log.md` and route the change through `skill-authoring`. When the gap becomes a repeated governance failure, also record it in `docs/governance/repeated_mistakes.md`.
