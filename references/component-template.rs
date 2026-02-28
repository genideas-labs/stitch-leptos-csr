use leptos::prelude::*;

/// StitchComponent — [Brief description of what this component renders]
///
/// Replace `StitchComponent` with the actual component name throughout this file.
#[component]
pub fn StitchComponent(
    /// Primary text content to display.
    #[prop(into)] title: String,
    /// Optional secondary description.
    #[prop(optional, into)] description: String,
    /// Optional click handler.
    #[prop(optional)] on_click: Option<Callback<()>>,
    /// Optional child elements.
    #[prop(optional)] children: Option<Children>,
) -> impl IntoView {
    view! {
        <div
            style="border: 1px solid var(--color-border); border-radius: 0.5rem; padding: 1rem; background: var(--color-bg-secondary);"
            on:click=move |_| {
                if let Some(ref cb) = on_click {
                    cb.run(());
                }
            }
        >
            <h3 style="font-size: 1rem; font-weight: 600; margin-bottom: 0.25rem;">
                {title}
            </h3>
            {(!description.is_empty()).then(|| view! {
                <p style="font-size: 0.85rem; color: var(--color-text-secondary);">
                    {description}
                </p>
            })}
            {children.map(|c| c())}
        </div>
    }
}
