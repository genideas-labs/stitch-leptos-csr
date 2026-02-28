# stitch-leptos-csr

Adapt [Google Stitch](https://stitch.withgoogle.com/) design workflows for **Rust + Leptos 0.7 CSR (WASM)** projects.

Ported from [google-labs-code/stitch-skills](https://github.com/google-labs-code/stitch-skills) (Apache-2.0).

## What it does

Replaces React/Next.js-centric Stitch skills with a Rust + Leptos CSR workflow:

| Original Stitch Skill | This Skill |
|---|---|
| `react:components` (JSX, React hooks, npm) | Leptos `#[component]`, signals, cargo |
| `shadcn-ui` (Radix/Base UI) | Design-token principles only |
| `design-md` (framework-agnostic) | Kept intact + Leptos hints |
| `enhance-prompt` (framework-agnostic) | Kept + Leptos integration constraints |
| `stitch-loop` (static HTML pipeline) | Baton pattern → Leptos routes |

## File structure

```
stitch-leptos-csr/
├── SKILL.md                                    # Agent instructions
├── README.md
├── references/
│   ├── skill-mapping.md                        # Original → Leptos mapping table
│   ├── leptos-implementation-checklist.md       # Quality gate
│   ├── prompt-template.md                       # Stitch prompt format
│   ├── component-template.rs                    # Leptos component starter
│   └── style-guide.json                         # CSS vars + Tailwind mapping
├── examples/
│   └── gold-standard-card.rs                    # Reference implementation
└── scripts/
    ├── fetch-stitch.sh                          # Download Stitch HTML
    └── validate-leptos-component.sh             # Component validation
```

## Installation

### As a Claude Code skill (project-level)

```bash
# Copy into .agents/skills/ (Codex) or .claude/skills/ (Claude Code)
npx skills add genideas-labs/stitch-leptos-csr -y
```

### As a git submodule

```bash
git submodule add https://github.com/genideas-labs/stitch-leptos-csr.git .agents/skills/stitch-leptos-csr
```

## Usage

### Validate a component

```bash
bash scripts/validate-leptos-component.sh app/src/components/my_component.rs
```

### Workflow modes

1. **Prompt enhancement** — Improve Stitch prompts with project design language
2. **Design system** — Generate `DESIGN.md` from Stitch assets
3. **Leptos implementation** — Convert Stitch screens to Leptos components
4. **Loop mode** — Iterative baton-based build cycles

## Credits

Based on [google-labs-code/stitch-skills](https://github.com/google-labs-code/stitch-skills) (Apache-2.0 License).

## License

Apache-2.0
