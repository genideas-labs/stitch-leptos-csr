use leptos::prelude::*;

/// Gold Standard: ActivityCard
/// Leptos CSR port of the Stitch react-components gold standard example.
/// Demonstrates the complete pattern: typed props, CSS variables, conditional styling.

#[component]
pub fn ActivityCard(
    #[prop(into)] username: String,
    #[prop(into)] action: String,
    #[prop(into)] timestamp: String,
    #[prop(into)] avatar_url: String,
    #[prop(into)] repo_name: String,
) -> impl IntoView {
    let is_merged = action == "MERGED";
    let badge_style = if is_merged {
        "display: inline-block; padding: 0.125rem 0.5rem; font-size: 0.75rem; font-weight: 600; border-radius: 9999px; background: color-mix(in srgb, var(--color-accent) 30%, transparent); color: var(--color-accent);"
    } else {
        "display: inline-block; padding: 0.125rem 0.5rem; font-size: 0.75rem; font-weight: 600; border-radius: 9999px; background: color-mix(in srgb, var(--color-success) 30%, transparent); color: var(--color-primary);"
    };

    view! {
        <div style="display: flex; align-items: center; justify-content: space-between; gap: 1rem; border-radius: 0.5rem; background: var(--color-bg-secondary); padding: 1rem; min-height: 3.5rem; border: 1px solid var(--color-border);">
            <div style="display: flex; align-items: center; gap: 1rem; overflow: hidden;">
                <div
                    style=format!(
                        "width: 2.5rem; height: 2.5rem; flex-shrink: 0; border-radius: 50%; background-size: cover; background-position: center; background-image: url({});",
                        avatar_url
                    )
                    aria-label=format!("Avatar for {}", username)
                />
                <div style="display: flex; flex-wrap: wrap; align-items: center; gap: 0.5rem; font-size: 0.875rem;">
                    <a href="#" style="font-weight: 600; color: var(--color-primary); text-decoration: none;">
                        {username}
                    </a>
                    <span style=badge_style>{action}</span>
                    <span style="color: var(--color-text-secondary);">"in"</span>
                    <a href="#" style="color: var(--color-primary); text-decoration: none;">
                        {repo_name}
                    </a>
                </div>
            </div>
            <div style="flex-shrink: 0;">
                <p style="font-size: 0.875rem; color: var(--color-text-secondary);">
                    {timestamp}
                </p>
            </div>
        </div>
    }
}
