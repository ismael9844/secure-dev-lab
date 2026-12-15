#!/usr/bin/env bash
# One-time setup for Linux, macOS (with bash) or GitHub Codespaces.
set -e
python3 -m pip install --user semgrep pip-audit
mkdir -p "$HOME/.local/bin"
curl -sfL https://raw.githubusercontent.com/aquasecurity/trivy/main/contrib/install.sh | sh -s -- -b "$HOME/.local/bin"
V=$(curl -sI https://github.com/gitleaks/gitleaks/releases/latest | grep -i '^location' | sed 's#.*/tag/v##' | tr -d '\r\n')
curl -sL "https://github.com/gitleaks/gitleaks/releases/download/v${V}/gitleaks_${V}_linux_x64.tar.gz" | tar xz -C "$HOME/.local/bin" gitleaks
export PATH="$HOME/.local/bin:$PATH"
echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
semgrep --version; pip-audit --version; trivy --version; gitleaks version
