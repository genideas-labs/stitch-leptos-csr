# Stitch Skill Mapping (Original -> Leptos CSR)

Use this table to port existing Google Stitch skills into this project's Rust + Leptos workflow.

| Original skill | React/Next coupling | Leptos CSR replacement |
| --- | --- | --- |
| `react:components` | High (`tsx`, React hooks, npm validation) | Convert to `#[component]` modules, route pages in `app/src/pages`, cargo validation |
| `shadcn-ui` | High (Radix/Base UI + React component install flow) | Use design-token and accessibility principles only; implement project-local Leptos UI components |
| `design-md` | Low | Keep mostly intact; add Leptos-oriented implementation hints in prompt output |
| `enhance-prompt` | Low | Keep structure; append Leptos integration constraints and section hierarchy rules |
| `stitch-loop` | Medium (static HTML site pipeline) | Keep baton pattern, but integrate into Leptos routes/components and update `app/src/lib.rs` |
| `remotion` | Medium (video stack is React-based by design) | Keep as optional separate Node pipeline; not required for Leptos UI implementation |

## Minimum Practical Port

If porting incrementally, prioritize in this order:

1. `react:components` -> Leptos component conversion flow
2. `stitch-loop` -> route-aware Leptos integration loop
3. `enhance-prompt` + `design-md` -> keep and tune
4. `shadcn-ui` -> optional, principles only
5. `remotion` -> optional, separate deliverable
