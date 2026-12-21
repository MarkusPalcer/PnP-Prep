#!/usr/bin/env bash
set -euo pipefail

# Ensure we run as root
if [ "$(id -u)" -ne 0 ]; then
  echo "ERROR: This script must run as root" >&2
  exit 1
fi

# Ensure the latextesting submodule is checked out
if [ ! -d "/workspace/gems/latextesting" ] || [ ! -f "/workspace/gems/latextesting/Gemfile" ]; then
  echo "ERROR: Submodule gems/latextesting is not checked out" >&2
  exit 1
fi

# Unset frozen so we can modify Gemfile.lock
bundle config unset frozen

# Trap exit: always restore frozen mode
trap 'bundle config set frozen true' EXIT

# Install gems for the latextesting submodule first
(
  cd /workspace/gems/latextesting
  bundle install
)

# Then install gems from the root Gemfile
cd /workspace
bundle install
