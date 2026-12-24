#!/usr/bin/env bash
# Community on a Developer or CI Machine  (Module 3: Get Docker up and Running)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
# Add Docker's signing key
sudo apt-get update
sudo apt-get install -y ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
. /etc/os-release
sudo curl -fsSL "https://download.docker.com/linux/${ID}/gpg" -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository for this distribution and release
echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] \
https://download.docker.com/linux/${ID} ${VERSION_CODENAME} stable" \
  | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Install the engine and plugins
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io \
  docker-buildx-plugin docker-compose-plugin

# ---- Step 2 ----
cd "$REPO"
sudo dnf -y install dnf-plugins-core
sudo dnf config-manager addrepo --from-repofile=https://download.docker.com/linux/fedora/docker-ce.repo
sudo dnf install -y docker-ce docker-ce-cli containerd.io \
  docker-buildx-plugin docker-compose-plugin
sudo systemctl enable --now docker

# ---- Step 3 ----
cd "$REPO"
sudo usermod -aG docker "$USER"
docker run --rm hello-world
