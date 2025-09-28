use dioxus::prelude::*;

fn main() {
    dioxus::launch(App);
}

#[component]
fn App() -> Element {
    rsx! {
        div {
            style: "padding: 20px; font-family: sans-serif;",
            h1 { "dv" }
            p { "elegant, intelligent document viewing" }
            p {
                style: "color: #666;",
                "Ready for development - MVP features to be implemented"
            }
        }
    }
}
