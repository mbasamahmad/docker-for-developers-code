# Docker for Developers: Educative course environment
#
# Build from the repository root, so the course code is in the build context:
#   docker build -f educative/Dockerfile -t docker-for-developers-env .
#
# The image gives every Terminal widget a working Docker Engine (with the
# compose, buildx, scout and rootless plugins), kubectl, kind and the course
# code in /usercode/docker-for-developers-code.

FROM educative-container-registry-service-689424199408.us-central1.run.app/educative-ubuntu-microvm:latest

ENV DEBIAN_FRONTEND=noninteractive

# Tool versions. Check these before each course update.
ARG KIND_VERSION=v0.33.0
ARG KUBECTL_MINOR=v1.36

# ==========================================
# 1. BASE SYSTEM
# ==========================================
# Only what the lessons call directly: curl, git, jq, sudo and the packages
# that Docker Engine and rootless mode need (iptables, uidmap).
RUN apt-get update && apt-get install -y --no-install-recommends \
    ca-certificates \
    curl \
    wget \
    gnupg \
    git \
    jq \
    sudo \
    less \
    nano \
    tree \
    procps \
    iproute2 \
    iptables \
    uidmap \
    dbus-user-session \
    && rm -rf /var/lib/apt/lists/*

# ==========================================
# 2. DOCKER ENGINE AND PLUGINS
# ==========================================
# The course uses Compose v2 ("docker compose"), BuildKit through buildx,
# rootless mode (Module 3) and Docker Scout (Module 9), so all four plugins
# come from Docker's own apt repository.
# The codename is read from /etc/os-release because lsb_release can break
# when the system Python is replaced.
RUN install -m 0755 -d /etc/apt/keyrings && \
    curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc && \
    chmod a+r /etc/apt/keyrings/docker.asc && \
    . /etc/os-release && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/ubuntu ${VERSION_CODENAME} stable" \
    > /etc/apt/sources.list.d/docker.list && \
    apt-get update && apt-get install -y --no-install-recommends \
    docker-ce \
    docker-ce-cli \
    containerd.io \
    docker-buildx-plugin \
    docker-compose-plugin \
    docker-ce-rootless-extras \
    && rm -rf /var/lib/apt/lists/*

# Some older guides still type "docker-compose". Send it to Compose v2
# instead of installing the retired standalone binary.
RUN printf '#!/bin/sh\nexec docker compose "$@"\n' > /usr/local/bin/docker-compose && \
    chmod +x /usr/local/bin/docker-compose

# Docker Scout CLI plugin (image scanning lesson in Module 9).
RUN curl -fsSL https://raw.githubusercontent.com/docker/scout-cli/main/install.sh -o /tmp/install-scout.sh && \
    sh /tmp/install-scout.sh && \
    rm /tmp/install-scout.sh

# ==========================================
# 3. KUBERNETES TOOLS (Module 12)
# ==========================================
RUN curl -fsSL https://pkgs.k8s.io/core:/stable:/${KUBECTL_MINOR}/deb/Release.key | \
    gpg --dearmor -o /etc/apt/keyrings/kubernetes-apt-keyring.gpg && \
    chmod a+r /etc/apt/keyrings/kubernetes-apt-keyring.gpg && \
    echo "deb [signed-by=/etc/apt/keyrings/kubernetes-apt-keyring.gpg] https://pkgs.k8s.io/core:/stable:/${KUBECTL_MINOR}/deb/ /" \
    > /etc/apt/sources.list.d/kubernetes.list && \
    apt-get update && apt-get install -y --no-install-recommends kubectl && \
    rm -rf /var/lib/apt/lists/*

# kind for the right CPU type (amd64 or arm64).
RUN ARCH="$(dpkg --print-architecture)" && \
    curl -fsSLo /usr/local/bin/kind "https://kind.sigs.k8s.io/dl/${KIND_VERSION}/kind-linux-${ARCH}" && \
    chmod +x /usr/local/bin/kind

# ==========================================
# 4. START DOCKER IN EVERY TERMINAL
# ==========================================
# Starts dockerd in the background the first time a shell opens, and waits
# until it answers, so the first lesson command never fails with
# "Cannot connect to the Docker daemon".
COPY educative/start-docker.sh /usr/local/bin/start-docker
RUN chmod +x /usr/local/bin/start-docker && \
    printf '# Start Docker for the course terminal\n/usr/local/bin/start-docker\n' > /etc/profile.d/10-start-docker.sh && \
    echo '/usr/local/bin/start-docker' >> /etc/bash.bashrc

# ==========================================
# 5. APP: COURSE CODE
# ==========================================
# The "Tags Matter" lesson tags images with "git rev-parse --short HEAD",
# so the course code is a Git repository with one commit.
COPY . /usercode/docker-for-developers-code
RUN cd /usercode/docker-for-developers-code && \
    git init -q -b main && \
    git -c user.name="Mian Basam Ahmad" -c user.email="course@educative.io" add -A && \
    git -c user.name="Mian Basam Ahmad" -c user.email="course@educative.io" commit -q -m "Docker for Developers course code" && \
    chmod +x lessons/*/*/commands.sh m06-create-images/*/*.sh m09-secure-images/compose-secrets/make-secrets.sh

WORKDIR /usercode/docker-for-developers-code

# Quick check that every tool is on the PATH (the daemon is not running at build time).
RUN docker --version && docker compose version && docker buildx version && \
    kubectl version --client && kind version && git --version && jq --version
