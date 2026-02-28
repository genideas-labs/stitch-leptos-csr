---
name: stitch-leptos-csr
description: Adapt Google Stitch workflows for Rust + Leptos CSR projects. Use when a task involves converting Stitch outputs into Leptos components/pages, enhancing Stitch prompts with project design rules, or running iterative Stitch build loops without React/Next.js or shadcn dependencies.
---

# Stitch for Leptos CSR

Use this skill to replace React/Next.js-centric Stitch skills with a Rust + Leptos CSR workflow.

Read [references/skill-mapping.md](references/skill-mapping.md) to map original Stitch skills to Leptos equivalents.

## Workflow Modes

Pick one mode based on the request:

1. **Prompt enhancement mode**: Improve a raw Stitch prompt using project design language.
2. **Design system mode**: Generate or update `DESIGN.md` from Stitch project assets.
3. **Leptos implementation mode**: Convert Stitch screen output into `app/src/components/*` and/or `app/src/pages/*`.
4. **Loop mode**: Run iterative `next-prompt.md` -> Stitch -> Leptos integration cycles.

## Retrieval and Asset Download

1. Discover Stitch tool namespace with `list_tools`.
2. Fetch screen metadata with `[prefix]:get_screen`.
3. Download `htmlCode.downloadUrl` using:

```bash
bash scripts/fetch-stitch.sh "<signed-url>" "<output-file>"
```

4. Use `screenshot.downloadUrl` as visual intent reference.

## Reference Files

| File | Purpose |
|------|---------|
| [references/skill-mapping.md](references/skill-mapping.md) | Original Stitch skill → Leptos equivalents |
| [references/prompt-template.md](references/prompt-template.md) | Stitch prompt baseline format |
| [references/leptos-implementation-checklist.md](references/leptos-implementation-checklist.md) | Quality gate checklist |
| [references/style-guide.json](references/style-guide.json) | Project CSS variables, Tailwind→CSS mapping, Leptos view! gotchas |
| [references/component-template.rs](references/component-template.rs) | Leptos component starter skeleton |
| [examples/gold-standard-card.rs](examples/gold-standard-card.rs) | Complete ActivityCard port — reference implementation |

## Leptos Implementation Rules

Follow these rules when converting Stitch output:

1. Write Leptos components with `#[component]` and `-> impl IntoView`.
2. Keep route pages under `app/src/pages/`.
3. Keep reusable UI under `app/src/components/`.
4. Add new routes in `app/src/lib.rs` with `leptos_router` `Route`.
5. Prefer existing CSS variables and classes in `style/main.css` and `style/themes/*`.
6. Avoid direct Tailwind copy/paste unless the project already uses Tailwind.
7. Remove React-specific constructs (`className`, hooks, JSX-only patterns).
8. Keep async loading in CSR using `wasm_bindgen_futures::spawn_local`.
9. Reuse shared DTOs from `shared/` when API data is involved.

Run `bash scripts/validate-leptos-component.sh <file>` on newly created components.

## Prompt Enhancement Rules (Leptos-aware)

When enhancing Stitch prompts:

1. Preserve semantic design language (`DESIGN.md`) and exact color hexes.
2. Add implementation constraints:
   - "Output will be integrated into Rust + Leptos CSR components."
   - "Prefer reusable CSS classes and CSS variables over utility-class explosion."
3. Ask for predictable section hierarchy that maps cleanly to Leptos subcomponents.
4. For edits, request one bounded change at a time.

Use [references/prompt-template.md](references/prompt-template.md) for a baseline format.

## Loop Mode (Leptos)

Use `next-prompt.md` as baton, but integrate into app routes instead of static HTML-only output:

1. Read `next-prompt.md` frontmatter:
   - `page`: route slug (for example `settings`)
   - `target`: Rust page file path (for example `app/src/pages/settings.rs`)
2. Generate a Stitch screen from the prompt body.
3. Convert screen to Leptos page/component files.
4. Wire route in `app/src/lib.rs`.
5. Update navigation links if needed.
6. Update `next-prompt.md` for the next iteration.

## Validation Commands

Use the smallest valid command set for the touched layer:

- App-only changes:
```bash
cargo test -p app
```

- Routing/WASM initialization path changes:
```bash
cargo leptos build --release
```

- Shared/server contract changes:
```bash
cargo test --workspace
```

## Quality Gate

Before handoff, run the checklist in [references/leptos-implementation-checklist.md](references/leptos-implementation-checklist.md).

## Notes on Original Stitch Skills

The original `react:components`, `shadcn-ui`, and parts of `stitch-loop` are framework-coupled.
Port intent, not framework code:

1. Keep decomposition, validation, and design-token alignment.
2. Replace React file conventions with Leptos module/page conventions.
3. Replace npm-based validation with cargo + simple Rust/HTML hygiene checks.
