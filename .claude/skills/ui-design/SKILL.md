---
name: ui-design
description: UI and UX principles for screens, HTML mockups and UI code. Use when designing, mocking up, building or reviewing any user interface.
---
# UI Design

1. Reuse existing patterns, components, spacing and colours before inventing new ones.
2. Colours, spacing, radii and font sizes as CSS custom properties in :root.
3. Spacing on a 4/8 scale: 4, 8, 12, 16, 24, 32, 48, 64. A small type scale.
4. Every component has its states: default, hover, focus-visible, disabled, loading, empty, error, success.
5. Mobile-first unless the project is desktop-only.
6. Accessible by default: semantic HTML, visible focus, 4.5:1 contrast, labelled inputs, keyboard operable, prefers-reduced-motion.
7. Prefer CSS over JS for visuals; no heavy libraries for small effects.
8. Realistic content, never lorem ipsum.

## Mockups
- One self-contained HTML file: inline CSS and JS, no build step, no external CDNs.
- Show the main states, switchable with a small toggle bar at the top.
- No console errors.
