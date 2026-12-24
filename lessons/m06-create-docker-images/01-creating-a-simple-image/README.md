# Creating a Simple Image

**Module 6: Create Docker Images** · Lesson 1 · REFRESHED

*Write a two-line Dockerfile, build it into an image, and run a container from it.*

**Run commands from:** `m06-create-images/01-hello`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m06-create-images/01-hello/Dockerfile`](../../../m06-create-images/01-hello/Dockerfile)

## Code and commands, in lesson order

**File: `m06-create-images/01-hello/Dockerfile`**

```dockerfile
FROM debian:13-slim
CMD ["echo", "Hello from SnipLink's first image!"]
```

**Run in a terminal**

```bash
docker build -t sniplink-hello .
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
[+] Building 3.1s (5/5) FINISHED                              docker:default
 => [internal] load build definition from Dockerfile                    0.0s
 => => transferring dockerfile: 98B                                     0.0s
 => [internal] load metadata for docker.io/library/debian:13-slim       1.2s
 => [internal] load .dockerignore                                       0.0s
 => [1/1] FROM docker.io/library/debian:13-slim@sha256:...              1.6s
 => exporting to image                                                  0.1s
 => => writing image sha256:...                                         0.0s
 => => naming to docker.io/library/sniplink-hello:latest                0.0s
```

**Run in a terminal**

```bash
docker run --rm sniplink-hello
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
Hello from SnipLink's first image!
```

**Run in a terminal**

```bash
docker run --rm sniplink-hello echo "Short links are coming soon."
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
Short links are coming soon.
```
