---
name: ui-design
description: UI and UX design principles for screens, prototypes and UI reviews. Use when designing, prototyping or reviewing any user interface.
---
# UI Design Principles

1. Consistency first. Reuse existing patterns, components, spacing and colours before inventing new ones.
2. Design tokens. Colours, spacing, radii, shadows and font sizes are CSS custom properties in :root. Propose tokens before any large redesign.
3. Spacing scale on a 4/8 base: 4, 8, 12, 16, 24, 32, 48, 64. A limited, purposeful type scale.
4. Every component has all its states: default, hover, focus-visible, active, disabled, loading, empty, error, success.
5. Mobile-first responsive CSS unless the project is desktop-only.
6. Accessibility by default: semantic elements, visible focus, 4.5:1 text contrast, labelled inputs, full keyboard operation, prefers-reduced-motion respected.
7. Performance: no heavy libraries for small effects; prefer CSS over JS for visuals.
8. Realistic content, never lorem ipsum.

## Prototype code
- Self-contained HTML. CSS grouped as tokens, base, layout, components, utilities, media queries.
- Comment only non-obvious decisions. No console errors. No globals in new JS.
- Above ~1500 lines, suggest splitting into CSS and JS files.
