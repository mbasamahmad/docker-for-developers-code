#!/usr/bin/env bash
# Orchestration Basics  (Module 12: More About Running Containers)
# Runs the terminal steps of this lesson in order.
# Steps marked INTERACTIVE wait for you or keep running: stop them with Ctrl-C, or press Ctrl-P Ctrl-Q to detach.
# Expected outputs are in README.md next to this file.
REPO="$(cd "$(dirname "$0")/../../.." && pwd)"

# ---- Step 1 ----
cd "$REPO"
kind create cluster --name sniplink --config m12-running-containers/k8s/kind-config.yaml

# ---- Step 2 ----
cd "$REPO"
docker build -t sniplink-edge:1.0.0 m10-forget-sdk-installs/sniplink-edge
kind load docker-image sniplink-edge:1.0.0 --name sniplink

# ---- Step 3 ----
cd "$REPO"
kubectl apply -f m12-running-containers/k8s/deployment.yaml -f m12-running-containers/k8s/service.yaml
kubectl get pods

# ---- Step 4 ----
cd "$REPO/m12-running-containers/k8s"
kubectl port-forward svc/sniplink-edge 8080:80
curl "http://localhost:8080/api/slug?url=https://example.com"

# ---- Step 5 ----
cd "$REPO/m12-running-containers/k8s"
kubectl scale deployment sniplink-edge --replicas=5
kubectl set image deployment/sniplink-edge sniplink-edge=sniplink-edge:1.1.0
kubectl rollout status deployment/sniplink-edge
kubectl rollout undo deployment/sniplink-edge

# ---- Step 6 ----
cd "$REPO/m12-running-containers/k8s"
kind delete cluster --name sniplink
