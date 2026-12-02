#!/usr/bin/env bash
# Bootstrap tooling for Codex & CI
set -euxo pipefail

HUGO_VERSION="0.171.0"
HUGO_SHA256="1529ee0f88812ade2f8b3dbea82f5947e39af2e95e1d68b2c184deb066180150"
HTMLTEST_VERSION="0.17.0"  # internal‑link checker               ﻿ [oai_citation:1‡github.com](https://github.com/cloudposse/packages?utm_source=chatgpt.com)
LH_VERSION="12.6.1"        # Lighthouse CLI                      ﻿ [oai_citation:2‡npmjs.com](https://www.npmjs.com/package/%40lhci/cli?utm_source=chatgpt.com)

# --- Hugo (verified Linux amd64 release archive) ---
hugo_dir=$(mktemp -d)
trap 'rm -rf "$hugo_dir"' EXIT
hugo_archive="$hugo_dir/hugo.tar.gz"
wget -qO "$hugo_archive" "https://github.com/gohugoio/hugo/releases/download/v${HUGO_VERSION}/hugo_${HUGO_VERSION}_linux-amd64.tar.gz"
printf '%s  %s\n' "$HUGO_SHA256" "$hugo_archive" | sha256sum -c -
tar -xzf "$hugo_archive" -C "$hugo_dir" hugo
install -m0755 "$hugo_dir/hugo" /usr/local/bin/hugo

# --- htmltest ---
wget -qO- https://github.com/wjdp/htmltest/releases/download/v${HTMLTEST_VERSION}/htmltest_${HTMLTEST_VERSION}_linux_amd64.tar.gz | \
  tar -xz htmltest && install -m0755 htmltest /usr/local/bin/htmltest

# --- Lighthouse CLI ---
npm install -g lighthouse@${LH_VERSION} @lhci/cli@latest

# --- Markdown linter ---
npm install -g markdownlint-cli@0.39.0

echo "✅ Toolchain ready"
