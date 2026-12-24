# Run an Image on Another Machine

**Module 8: Publish Docker Images** · Lesson 5 · REFRESHED

*Pull a published image by tag or by digest and run it anywhere Docker runs.*

**Run commands from:** `m06-create-images/03-slug-cli`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker run --rm docker.io/<your-docker-id>/sniplink-slug:1.0.0 https://docs.docker.com/compose/
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
Unable to find image '<your-docker-id>/sniplink-slug:1.0.0' locally
1.0.0: Pulling from <your-docker-id>/sniplink-slug
...
https://docs.docker.com/compose/ -> 0AQvtID
```

**Run in a terminal**

```bash
docker image inspect --format '{{index .RepoDigests 0}}' <your-docker-id>/sniplink-slug:1.0.0
docker pull <your-docker-id>/sniplink-slug@sha256:<digest>
```

**Run in a terminal**

```bash
docker pull --platform linux/arm64 <your-docker-id>/sniplink-slug:1.0.0
```
