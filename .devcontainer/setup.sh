#!/bin/bash
set -e

# https://dioxuslabs.com/learn/0.6/getting_started/#linux
sudo apt-get update
sudo apt-get install -y \
    libwebkit2gtk-4.1-dev \
    build-essential \
    curl \
    wget \
    file \
    libxdo-dev \
    libssl-dev \
    libayatana-appindicator3-dev \
    librsvg2-dev

# https://dioxuslabs.com/learn/0.6/getting_started/#install-rust
rustup target add wasm32-unknown-unknown

# https://dioxuslabs.com/learn/0.6/getting_started/#install-cargo-binstall
curl -L --proto '=https' --tlsv1.2 -sSf \
    https://raw.githubusercontent.com/cargo-bins/cargo-binstall/main/install-from-binstall-release.sh | bash

# https://dioxuslabs.com/learn/0.6/getting_started/#install-the-dioxus-cli
cargo binstall dioxus-cli --no-confirm
