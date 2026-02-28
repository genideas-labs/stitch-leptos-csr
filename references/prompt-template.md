# Stitch Prompt Template (Leptos CSR Friendly)

Use this template when improving prompts for iterative Leptos integration.

```markdown
[One-line page purpose + atmosphere]

**DESIGN SYSTEM (REQUIRED):**
- Platform: Web, Desktop-first (or Mobile-first)
- Theme: [Light/Dark + style descriptors]
- Background: [Descriptive name] (#hex)
- Primary Accent: [Descriptive name] (#hex) for [role]
- Text Primary: [Descriptive name] (#hex)
- Typography: [Font family + hierarchy guidance]
- Layout: [Spacing + container guidance]

**LEPTOS INTEGRATION CONSTRAINTS (REQUIRED):**
- Output will be implemented in Rust + Leptos CSR components.
- Keep section hierarchy explicit for clean component extraction.
- Favor reusable class blocks and CSS variables over inline style duplication.

**Page Structure:**
1. **Header:** [content]
2. **Hero or Intro:** [content]
3. **Primary Content:** [content]
4. **Secondary Content / CTA:** [content]
5. **Footer:** [content]
```

## Targeted edit format

For incremental edits, append:

```markdown
**Scope Guard:**
- Apply only this change.
- Preserve all existing layout and copy unless explicitly changed.
```
