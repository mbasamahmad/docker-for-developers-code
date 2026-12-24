# Orchestration Basics

**Module 12: More About Running Containers** · Lesson 5 · REFRESHED

*Run several copies of a container across machines with Kubernetes, starting with a local kind cluster.*

**Run commands from:** `m12-running-containers/k8s`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m12-running-containers/k8s/kind-config.yaml`](../../../m12-running-containers/k8s/kind-config.yaml)
- [`m12-running-containers/k8s/deployment.yaml`](../../../m12-running-containers/k8s/deployment.yaml)
- [`m12-running-containers/k8s/service.yaml`](../../../m12-running-containers/k8s/service.yaml)

## Code and commands, in lesson order

**File: `m12-running-containers/k8s/kind-config.yaml`**

```yaml
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
nodes:
  - role: control-plane
  - role: worker
  - role: worker
```

**Run in a terminal**

```bash
kind create cluster --name sniplink --config m12-running-containers/k8s/kind-config.yaml
```

**Run in a terminal**

```bash
docker build -t sniplink-edge:1.0.0 m10-forget-sdk-installs/sniplink-edge
kind load docker-image sniplink-edge:1.0.0 --name sniplink
```

**File: `m12-running-containers/k8s/deployment.yaml`**

```yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: sniplink-edge
  labels:
    app: sniplink-edge
spec:
  replicas: 3
  selector:
    matchLabels:
      app: sniplink-edge
  strategy:
    type: RollingUpdate
    rollingUpdate:
      maxSurge: 1
      maxUnavailable: 0
  template:
    metadata:
      labels:
        app: sniplink-edge
    spec:
      containers:
        - name: sniplink-edge
          image: sniplink-edge:1.0.0
          imagePullPolicy: IfNotPresent
          ports:
            - containerPort: 8080
          readinessProbe:
            httpGet:
              path: /healthz
              port: 8080
            periodSeconds: 5
          livenessProbe:
            httpGet:
              path: /healthz
              port: 8080
            periodSeconds: 10
          resources:
            requests:
              cpu: 50m
              memory: 16Mi
            limits:
              cpu: 250m
              memory: 64Mi
```

**File: `m12-running-containers/k8s/service.yaml`**

```yaml
apiVersion: v1
kind: Service
metadata:
  name: sniplink-edge
spec:
  selector:
    app: sniplink-edge
  ports:
    - port: 80
      targetPort: 8080
```

**Run in a terminal**

```bash
kubectl apply -f m12-running-containers/k8s/deployment.yaml -f m12-running-containers/k8s/service.yaml
kubectl get pods
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
NAME                             READY   STATUS    RESTARTS   AGE
sniplink-edge-6c9f8d7b5d-4kq2m   1/1     Running   0          15s
sniplink-edge-6c9f8d7b5d-9xv7p   1/1     Running   0          15s
sniplink-edge-6c9f8d7b5d-tw8rn   1/1     Running   0          15s
```

**Run in a terminal**

```bash
kubectl port-forward svc/sniplink-edge 8080:80
curl "http://localhost:8080/api/slug?url=https://example.com"
```

**Run in a terminal**

```bash
kubectl scale deployment sniplink-edge --replicas=5
kubectl set image deployment/sniplink-edge sniplink-edge=sniplink-edge:1.1.0
kubectl rollout status deployment/sniplink-edge
kubectl rollout undo deployment/sniplink-edge
```

**Run in a terminal**

```bash
kind delete cluster --name sniplink
```
