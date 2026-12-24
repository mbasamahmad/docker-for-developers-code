# Images Are Created Locally

**Module 6: Create Docker Images** · Lesson 3 · REFRESHED

*Find the images you built, see the layers inside them, and understand how the build cache speeds up rebuilds.*

**Run commands from:** `m06-create-images/02-landing-page`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Code and commands, in lesson order

**Run in a terminal**

```bash
docker image ls
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
REPOSITORY         TAG             IMAGE ID       CREATED          SIZE
sniplink-landing   latest          5c2f0e7a91d4   2 minutes ago    50.1MB
sniplink-hello     latest          8a71b3c0e2f6   10 minutes ago   78.6MB
nginx              stable-alpine   1f0d4c3a8b52   3 weeks ago      50.1MB
debian             13-slim         c3e2a9d4f7b1   2 weeks ago      78.6MB
```

**Run in a terminal**

```bash
docker history sniplink-landing
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
IMAGE          CREATED         CREATED BY                                      SIZE
5c2f0e7a91d4   2 minutes ago   COPY site/ /usr/share/nginx/html/ # buildkit    1.43kB
<missing>      3 weeks ago     CMD ["nginx" "-g" "daemon off;"]                0B
<missing>      3 weeks ago     STOPSIGNAL SIGQUIT                              0B
<missing>      3 weeks ago     EXPOSE map[80/tcp:{}]                           0B
...
```

**Run in a terminal**

```bash
docker build -t sniplink-landing .
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
[+] Building 0.4s (7/7) FINISHED                              docker:default
 => [internal] load build definition from Dockerfile                    0.0s
 ...
 => [1/2] FROM docker.io/library/nginx:stable-alpine@sha256:...         0.0s
 => CACHED [2/2] COPY site/ /usr/share/nginx/html/                      0.0s
 => exporting to image                                                  0.0s
```

**Run in a terminal**

```bash
docker image rm sniplink-hello
```
