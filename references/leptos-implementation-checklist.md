# Leptos Stitch Implementation Checklist

## Structure

- [ ] New route page exists under `app/src/pages/` when required.
- [ ] Reusable sections are moved into `app/src/components/`.
- [ ] `app/src/lib.rs` route table updated for new page paths.

## Leptos correctness

- [ ] Component uses `#[component]`.
- [ ] Return type is `impl IntoView`.
- [ ] React-only syntax (`className`, JSX fragments without `view!`) is removed.
- [ ] Async operations use `wasm_bindgen_futures::spawn_local` where appropriate.

## Styling and design system

- [ ] Styling uses existing CSS classes or CSS variables from `style/main.css` or `style/themes/*`.
- [ ] No hardcoded hex color values in Rust view markup unless explicitly requested.
- [ ] Design language remains aligned with `DESIGN.md`.

## Verification

- [ ] `bash scripts/validate-leptos-component.sh <new-or-edited-file>` executed.
- [ ] `cargo test -p app` executed for app-only changes.
- [ ] `cargo leptos build --release` executed when routing/WASM path changed.

## Handoff

- [ ] Changed file list documented.
- [ ] Commands run + results documented.
- [ ] Unverified items and residual risks documented.
