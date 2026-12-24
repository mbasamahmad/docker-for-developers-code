# Docker Hub

**Module 8: Publish Docker Images** · Lesson 4 · REFRESHED

*Publish the slug tool to Docker Hub with an access token.*

**Run commands from:** `m06-create-images/03-slug-cli`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
export DOCKERHUB_USER=<your-docker-id>
read -rs DOCKERHUB_TOKEN    # paste the token, then press Enter
echo "$DOCKERHUB_TOKEN" | docker login --username "$DOCKERHUB_USER" --password-stdin
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
Login Succeeded
```

**Run in a terminal**

```bash
docker tag sniplink-slug:1.0.0 docker.io/$DOCKERHUB_USER/sniplink-slug:1.0.0
docker push docker.io/$DOCKERHUB_USER/sniplink-slug:1.0.0
```

**Run in a terminal**

```bash
echo "$GITHUB_TOKEN" | docker login ghcr.io --username <your-github-user> --password-stdin
docker tag sniplink-slug:1.0.0 ghcr.io/<your-github-user>/sniplink-slug:1.0.0
docker push ghcr.io/<your-github-user>/sniplink-slug:1.0.0
```
