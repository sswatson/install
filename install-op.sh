#!/usr/bin/env bash
# First-run installer for the 1Password CLI on Ubuntu.
#
# After this script:
#   eval $(op signin)
#   op document get dotfiles-bootstrap | bash

set -euo pipefail

if command -v op >/dev/null; then
  echo "✓ 1Password CLI already installed."
else
  curl -sS https://downloads.1password.com/linux/keys/1password.asc \
    | sudo gpg --dearmor --output /usr/share/keyrings/1password-archive-keyring.gpg
  echo "deb [arch=amd64 signed-by=/usr/share/keyrings/1password-archive-keyring.gpg] https://downloads.1password.com/linux/debian/amd64 stable main" \
    | sudo tee /etc/apt/sources.list.d/1password.list >/dev/null
  sudo apt update -qq
  sudo apt install -y -qq 1password-cli
  echo "✓ 1Password CLI installed."
fi

cat <<'EOF'

Next steps:
  1. eval $(op signin)
  2. op document get dotfiles-bootstrap | bash
EOF
