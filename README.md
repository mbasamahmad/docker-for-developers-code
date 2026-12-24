# Docker for Developers: course code

Complete, runnable code for every lesson of the revamped **Docker for Developers** course on Educative.
All examples use one case study, **SnipLink**, a URL shortener with a web front end, a Node.js API, PostgreSQL and Redis.

Author: Mian Basam Ahmad ([Mian-Basam](https://github.com/Mian-Basam)) · License: MIT

## What is in this repository

| Folder | What it holds |
|---|---|
| `sniplink/` | The full SnipLink app: `api/` (Node.js + Express), `web/` (nginx front end), `db/init.sql`, and the Compose files (`compose.yaml`, `compose.dev.yaml`, `compose.prod.yaml`) |
| `m06-create-images/` | Small images built in Module 6: hello, landing page, slug CLI, link checker, probe, visit log |
| `m08-publish-images/` | Image-size comparison and the BuildKit cache-mount example |
| `m09-secure-images/` | Build secrets and Compose runtime secrets |
| `m10-forget-sdk-installs/` | `sniplink-edge`, a Go service with a multi-stage Dockerfile that ends in `scratch` |
| `m11-profiles/` | The same slug service in Java, Node.js, PHP, .NET and Python |
| `m12-running-containers/` | Kubernetes manifests for a local kind cluster |
| `.github/workflows/` | GitHub Actions workflow that builds multi-platform images |
| `educative/` | The Dockerfile for the Educative course environment and its Docker start-up script |
| `lessons/` | One folder per lesson: a `README.md` with the lesson's complete code, commands and expected output, and a `commands.sh` that runs the commands from the right folder |

## How to use a lesson

1. Install Docker (Docker Desktop, or Docker Engine with the Compose plugin).
2. Open the lesson folder under `lessons/` and read its `README.md`.
3. Run the commands one at a time, or run them all with `bash lessons/<module>/<lesson>/commands.sh`.

Steps marked **INTERACTIVE** in `commands.sh` either wait for input or keep running (for example `docker compose up` or `docker logs -f`). Stop them with Ctrl-C, or detach from `-it` containers with Ctrl-P Ctrl-Q.
Lessons that publish images (Module 8) use variables such as `DOCKERHUB_USER` and `GITHUB_USER`. Set them first, for example `DOCKERHUB_USER=myname bash commands.sh`.

## Educative course environment

`educative/Dockerfile` builds the image that runs behind the course's Terminal widgets. It starts from Educative's `educative-ubuntu-microvm` base and adds:

- Docker Engine with the `compose`, `buildx`, `scout` and rootless plugins, plus a `docker-compose` shim that calls Compose v2
- `kubectl` and `kind` for Module 12
- `curl`, `git`, `jq` and `sudo`, which the lessons call directly
- the course code in `/usercode/docker-for-developers-code`, as a Git repository (the "Tags Matter" lesson runs `git rev-parse`)
- `educative/start-docker.sh`, which starts `dockerd` when a terminal opens and waits until it answers

Build it from the repository root:

```bash
docker build -f educative/Dockerfile -t docker-for-developers-env .
```

Tool versions are build arguments, for example `--build-arg KIND_VERSION=v0.33.0 --build-arg KUBECTL_MINOR=v1.36`.

## Quick start: the whole SnipLink stack

```bash
cd sniplink
cp .env.example .env          # then change POSTGRES_PASSWORD
docker compose up --build -d
curl -s -X POST localhost:8080/api/links -H 'content-type: application/json' -d '{"url":"https://docs.docker.com/compose/"}'
# open http://localhost:8080
```

## Reference codes

Every implementation of the slug algorithm (Node.js API, Go, Java, Node.js, PHP, Python) must return these codes:

| URL | Length 4 | Length 7 | Length 9 |
|---|---|---|---|
| https://example.com | VzSQ | 0d8VzSQ | 050d8VzSQ |
| https://docs.docker.com/compose/ | vtID | 0AQvtID | 120AQvtID |
| https://www.educative.io/courses/docker-for-developers | piYC | la5piYC | 02la5piYC |

## Lessons

### Module 1: Before Getting Started

| # | Lesson | Code files | Run it |
|---|---|---|---|
| 1 | [Introduction](lessons/m01-before-getting-started/01-introduction/README.md) | - | read only |
| 2 | [Meet SnipLink: The App We'll Containerize](lessons/m01-before-getting-started/02-meet-sniplink-the-app-we-ll-containerize/README.md) | 1 | [`commands.sh`](lessons/m01-before-getting-started/02-meet-sniplink-the-app-we-ll-containerize/commands.sh) |

### Module 2: Why Docker?

| # | Lesson | Code files | Run it |
|---|---|---|---|
| 1 | [A DevOps Enabler Tool](lessons/m02-why-docker/01-a-devops-enabler-tool/README.md) | - | [`commands.sh`](lessons/m02-why-docker/01-a-devops-enabler-tool/commands.sh) |
| 2 | [Solves Dependency Conflicts](lessons/m02-why-docker/02-solves-dependency-conflicts/README.md) | - | [`commands.sh`](lessons/m02-why-docker/02-solves-dependency-conflicts/commands.sh) |
| 3 | [Allows Easy Scaling Up](lessons/m02-why-docker/03-allows-easy-scaling-up/README.md) | - | see README |
| 4 | [Allows Seamless Upgrades](lessons/m02-why-docker/04-allows-seamless-upgrades/README.md) | - | [`commands.sh`](lessons/m02-why-docker/04-allows-seamless-upgrades/commands.sh) |
| 5 | [International Commerce Already Uses Containers](lessons/m02-why-docker/05-international-commerce-already-uses-containers/README.md) | - | read only |
| 6 | [Quiz](lessons/m02-why-docker/06-quiz/README.md) | - | read only |

### Module 3: Get Docker up and Running

| # | Lesson | Code files | Run it |
|---|---|---|---|
| 1 | [Various Products for Various Needs](lessons/m03-get-docker-up-and-running/01-various-products-for-various-needs/README.md) | - | [`commands.sh`](lessons/m03-get-docker-up-and-running/01-various-products-for-various-needs/commands.sh) |
| 2 | [Community on a Developer or CI Machine](lessons/m03-get-docker-up-and-running/02-community-on-a-developer-or-ci-machine/README.md) | - | [`commands.sh`](lessons/m03-get-docker-up-and-running/02-community-on-a-developer-or-ci-machine/commands.sh) |
| 3 | [Rootless Docker and Docker Desktop Alternatives](lessons/m03-get-docker-up-and-running/03-rootless-docker-and-docker-desktop-alternatives/README.md) | - | [`commands.sh`](lessons/m03-get-docker-up-and-running/03-rootless-docker-and-docker-desktop-alternatives/commands.sh) |

### Module 4: Basic Concepts

| # | Lesson | Code files | Run it |
|---|---|---|---|
| 1 | [Basic Concepts](lessons/m04-basic-concepts/01-basic-concepts/README.md) | 1 | see README |
| 2 | [Quiz](lessons/m04-basic-concepts/02-quiz/README.md) | - | read only |

### Module 5: Use Docker Images

| # | Lesson | Code files | Run it |
|---|---|---|---|
| 1 | [Do-It-Yourself: Run a Container](lessons/m05-use-docker-images/01-do-it-yourself-run-a-container/README.md) | - | [`commands.sh`](lessons/m05-use-docker-images/01-do-it-yourself-run-a-container/commands.sh) |
| 2 | [Container Management Commands](lessons/m05-use-docker-images/02-container-management-commands/README.md) | - | [`commands.sh`](lessons/m05-use-docker-images/02-container-management-commands/commands.sh) |
| 3 | [Do-It-Yourself: Post-Mortem Inspection](lessons/m05-use-docker-images/03-do-it-yourself-post-mortem-inspection/README.md) | - | [`commands.sh`](lessons/m05-use-docker-images/03-do-it-yourself-post-mortem-inspection/commands.sh) |
| 4 | [More About Docker Run](lessons/m05-use-docker-images/04-more-about-docker-run/README.md) | - | [`commands.sh`](lessons/m05-use-docker-images/04-more-about-docker-run/commands.sh) |
| 5 | [Getting Inside a Running Container with docker exec](lessons/m05-use-docker-images/05-getting-inside-a-running-container-with-docker-exec/README.md) | - | [`commands.sh`](lessons/m05-use-docker-images/05-getting-inside-a-running-container-with-docker-exec/commands.sh) |
| 6 | [Running a Server Container](lessons/m05-use-docker-images/06-running-a-server-container/README.md) | - | [`commands.sh`](lessons/m05-use-docker-images/06-running-a-server-container/commands.sh) |
| 7 | [Exercise: Run a Server Container](lessons/m05-use-docker-images/07-exercise-run-a-server-container/README.md) | - | read only |
| 8 | [Exercise Solution](lessons/m05-use-docker-images/08-exercise-solution/README.md) | - | [`commands.sh`](lessons/m05-use-docker-images/08-exercise-solution/commands.sh) |
| 9 | [Using Volumes](lessons/m05-use-docker-images/09-using-volumes/README.md) | - | [`commands.sh`](lessons/m05-use-docker-images/09-using-volumes/commands.sh) |
| 10 | [Where Do Images Come From?](lessons/m05-use-docker-images/10-where-do-images-come-from/README.md) | - | [`commands.sh`](lessons/m05-use-docker-images/10-where-do-images-come-from/commands.sh) |
| 11 | [Quiz](lessons/m05-use-docker-images/11-quiz/README.md) | - | read only |

### Module 6: Create Docker Images

| # | Lesson | Code files | Run it |
|---|---|---|---|
| 1 | [Creating a Simple Image](lessons/m06-create-docker-images/01-creating-a-simple-image/README.md) | 1 | [`commands.sh`](lessons/m06-create-docker-images/01-creating-a-simple-image/commands.sh) |
| 2 | [Creating an Image Including Files](lessons/m06-create-docker-images/02-creating-an-image-including-files/README.md) | 4 | [`commands.sh`](lessons/m06-create-docker-images/02-creating-an-image-including-files/commands.sh) |
| 3 | [Images Are Created Locally](lessons/m06-create-docker-images/03-images-are-created-locally/README.md) | - | [`commands.sh`](lessons/m06-create-docker-images/03-images-are-created-locally/commands.sh) |
| 4 | [Exercise: Build an Image and Run It](lessons/m06-create-docker-images/04-exercise-build-an-image-and-run-it/README.md) | 1 | see README |
| 5 | [Exercise Solution](lessons/m06-create-docker-images/05-exercise-solution/README.md) | 1 | [`commands.sh`](lessons/m06-create-docker-images/05-exercise-solution/commands.sh) |
| 6 | [Tags Matter](lessons/m06-create-docker-images/06-tags-matter/README.md) | - | [`commands.sh`](lessons/m06-create-docker-images/06-tags-matter/commands.sh) |
| 7 | [Parameters as Environment Variables](lessons/m06-create-docker-images/07-parameters-as-environment-variables/README.md) | 2 | [`commands.sh`](lessons/m06-create-docker-images/07-parameters-as-environment-variables/commands.sh) |
| 8 | [Exercise: Enable an Image to Be Parameterized](lessons/m06-create-docker-images/08-exercise-enable-an-image-to-be-parameterized/README.md) | - | [`commands.sh`](lessons/m06-create-docker-images/08-exercise-enable-an-image-to-be-parameterized/commands.sh) |
| 9 | [Exercise Solution](lessons/m06-create-docker-images/09-exercise-solution/README.md) | 2 | [`commands.sh`](lessons/m06-create-docker-images/09-exercise-solution/commands.sh) |
| 10 | [The Build Context and .dockerignore](lessons/m06-create-docker-images/10-the-build-context-and-dockerignore/README.md) | 1 | [`commands.sh`](lessons/m06-create-docker-images/10-the-build-context-and-dockerignore/commands.sh) |
| 11 | [Dockerfile Instructions in Depth](lessons/m06-create-docker-images/11-dockerfile-instructions-in-depth/README.md) | 2 | [`commands.sh`](lessons/m06-create-docker-images/11-dockerfile-instructions-in-depth/commands.sh) |
| 12 | [Storage](lessons/m06-create-docker-images/12-storage/README.md) | 2 | [`commands.sh`](lessons/m06-create-docker-images/12-storage/commands.sh) |
| 13 | [Networking](lessons/m06-create-docker-images/13-networking/README.md) | - | [`commands.sh`](lessons/m06-create-docker-images/13-networking/commands.sh) |
| 14 | [Learning More](lessons/m06-create-docker-images/14-learning-more/README.md) | - | read only |
| 15 | [Quiz](lessons/m06-create-docker-images/15-quiz/README.md) | - | read only |

### Module 7: Multi-Container Apps with Docker Compose

| # | Lesson | Code files | Run it |
|---|---|---|---|
| 1 | [Why Compose?](lessons/m07-multi-container-apps-with-docker-compose/01-why-compose/README.md) | - | [`commands.sh`](lessons/m07-multi-container-apps-with-docker-compose/01-why-compose/commands.sh) |
| 2 | [Writing Your First compose.yaml](lessons/m07-multi-container-apps-with-docker-compose/02-writing-your-first-compose-yaml/README.md) | 7 | [`commands.sh`](lessons/m07-multi-container-apps-with-docker-compose/02-writing-your-first-compose-yaml/commands.sh) |
| 3 | [Healthchecks, depends_on, Env Files, and Volumes](lessons/m07-multi-container-apps-with-docker-compose/03-healthchecks-depends-on-env-files-and-volumes/README.md) | 2 | [`commands.sh`](lessons/m07-multi-container-apps-with-docker-compose/03-healthchecks-depends-on-env-files-and-volumes/commands.sh) |
| 4 | [Developing with Compose: Bind Mounts and compose watch](lessons/m07-multi-container-apps-with-docker-compose/04-developing-with-compose-bind-mounts-and-compose-watch/README.md) | 1 | [`commands.sh`](lessons/m07-multi-container-apps-with-docker-compose/04-developing-with-compose-bind-mounts-and-compose-watch/commands.sh) |
| 5 | [Profiles and Multiple Compose Files](lessons/m07-multi-container-apps-with-docker-compose/05-profiles-and-multiple-compose-files/README.md) | 1 | [`commands.sh`](lessons/m07-multi-container-apps-with-docker-compose/05-profiles-and-multiple-compose-files/commands.sh) |
| 6 | [Exercise: Add a Web Front End to SnipLink](lessons/m07-multi-container-apps-with-docker-compose/06-exercise-add-a-web-front-end-to-sniplink/README.md) | - | [`commands.sh`](lessons/m07-multi-container-apps-with-docker-compose/06-exercise-add-a-web-front-end-to-sniplink/commands.sh) |
| 7 | [Exercise Solution](lessons/m07-multi-container-apps-with-docker-compose/07-exercise-solution/README.md) | 5 | [`commands.sh`](lessons/m07-multi-container-apps-with-docker-compose/07-exercise-solution/commands.sh) |
| 8 | [Quiz](lessons/m07-multi-container-apps-with-docker-compose/08-quiz/README.md) | - | read only |

### Module 8: Publish Docker Images

| # | Lesson | Code files | Run it |
|---|---|---|---|
| 1 | [Rationale for Publishing](lessons/m08-publish-docker-images/01-rationale-for-publishing/README.md) | - | read only |
| 2 | [Registries](lessons/m08-publish-docker-images/02-registries/README.md) | - | read only |
| 3 | [Publishing an Image](lessons/m08-publish-docker-images/03-publishing-an-image/README.md) | 1 | [`commands.sh`](lessons/m08-publish-docker-images/03-publishing-an-image/commands.sh) |
| 4 | [Docker Hub](lessons/m08-publish-docker-images/04-docker-hub/README.md) | - | [`commands.sh`](lessons/m08-publish-docker-images/04-docker-hub/commands.sh) |
| 5 | [Run an Image on Another Machine](lessons/m08-publish-docker-images/05-run-an-image-on-another-machine/README.md) | - | [`commands.sh`](lessons/m08-publish-docker-images/05-run-an-image-on-another-machine/commands.sh) |
| 6 | [Exercise: Publish an Image and Run a Container on Another Machine](lessons/m08-publish-docker-images/06-exercise-publish-an-image-and-run-a-container-on-another-mac/README.md) | - | see README |
| 7 | [Exercise Solution](lessons/m08-publish-docker-images/07-exercise-solution/README.md) | 1 | [`commands.sh`](lessons/m08-publish-docker-images/07-exercise-solution/commands.sh) |
| 8 | [Private Registries](lessons/m08-publish-docker-images/08-private-registries/README.md) | - | [`commands.sh`](lessons/m08-publish-docker-images/08-private-registries/commands.sh) |
| 9 | [Size Matters](lessons/m08-publish-docker-images/09-size-matters/README.md) | 3 | [`commands.sh`](lessons/m08-publish-docker-images/09-size-matters/commands.sh) |
| 10 | [BuildKit, Cache Mounts, and Multi-Platform Images](lessons/m08-publish-docker-images/10-buildkit-cache-mounts-and-multi-platform-images/README.md) | 1 | [`commands.sh`](lessons/m08-publish-docker-images/10-buildkit-cache-mounts-and-multi-platform-images/commands.sh) |
| 11 | [Quiz](lessons/m08-publish-docker-images/11-quiz/README.md) | - | read only |

### Module 9: Secure Your Images

| # | Lesson | Code files | Run it |
|---|---|---|---|
| 1 | [Run as a Non-Root User](lessons/m09-secure-your-images/01-run-as-a-non-root-user/README.md) | 1 | [`commands.sh`](lessons/m09-secure-your-images/01-run-as-a-non-root-user/commands.sh) |
| 2 | [Minimal Base Images and Digest Pinning](lessons/m09-secure-your-images/02-minimal-base-images-and-digest-pinning/README.md) | - | [`commands.sh`](lessons/m09-secure-your-images/02-minimal-base-images-and-digest-pinning/commands.sh) |
| 3 | [Handling Secrets](lessons/m09-secure-your-images/03-handling-secrets/README.md) | 3 | [`commands.sh`](lessons/m09-secure-your-images/03-handling-secrets/commands.sh) |
| 4 | [Scanning Images and SBOMs with Docker Scout and Trivy](lessons/m09-secure-your-images/04-scanning-images-and-sboms-with-docker-scout-and-trivy/README.md) | - | [`commands.sh`](lessons/m09-secure-your-images/04-scanning-images-and-sboms-with-docker-scout-and-trivy/commands.sh) |
| 5 | [Quiz](lessons/m09-secure-your-images/05-quiz/README.md) | - | read only |

### Module 10: Forget SDK Installs

| # | Lesson | Code files | Run it |
|---|---|---|---|
| 1 | [One Tool to Rule Them All](lessons/m10-forget-sdk-installs/01-one-tool-to-rule-them-all/README.md) | - | [`commands.sh`](lessons/m10-forget-sdk-installs/01-one-tool-to-rule-them-all/commands.sh) |
| 2 | [Building Rationally: Easy CI](lessons/m10-forget-sdk-installs/02-building-rationally-easy-ci/README.md) | 1 | [`commands.sh`](lessons/m10-forget-sdk-installs/02-building-rationally-easy-ci/commands.sh) |
| 3 | [Multi-Stage Dockerfiles](lessons/m10-forget-sdk-installs/03-multi-stage-dockerfiles/README.md) | 4 | [`commands.sh`](lessons/m10-forget-sdk-installs/03-multi-stage-dockerfiles/commands.sh) |
| 4 | [The Edit-Run Loop: Hot Reload and Dev Containers](lessons/m10-forget-sdk-installs/04-the-edit-run-loop-hot-reload-and-dev-containers/README.md) | 2 | [`commands.sh`](lessons/m10-forget-sdk-installs/04-the-edit-run-loop-hot-reload-and-dev-containers/commands.sh) |
| 5 | [Quiz](lessons/m10-forget-sdk-installs/05-quiz/README.md) | - | read only |

### Module 11: Docker with Common Development Profiles

| # | Lesson | Code files | Run it |
|---|---|---|---|
| 1 | [Introduction](lessons/m11-docker-with-common-development-profiles/01-introduction/README.md) | 1 | [`commands.sh`](lessons/m11-docker-with-common-development-profiles/01-introduction/commands.sh) |
| 2 | [Java](lessons/m11-docker-with-common-development-profiles/02-java/README.md) | 3 | [`commands.sh`](lessons/m11-docker-with-common-development-profiles/02-java/commands.sh) |
| 3 | [Node.js](lessons/m11-docker-with-common-development-profiles/03-node-js/README.md) | 5 | [`commands.sh`](lessons/m11-docker-with-common-development-profiles/03-node-js/commands.sh) |
| 4 | [PHP](lessons/m11-docker-with-common-development-profiles/04-php/README.md) | 4 | [`commands.sh`](lessons/m11-docker-with-common-development-profiles/04-php/commands.sh) |
| 5 | [.NET Core](lessons/m11-docker-with-common-development-profiles/05-net-core/README.md) | 5 | [`commands.sh`](lessons/m11-docker-with-common-development-profiles/05-net-core/commands.sh) |
| 6 | [Python](lessons/m11-docker-with-common-development-profiles/06-python/README.md) | 5 | [`commands.sh`](lessons/m11-docker-with-common-development-profiles/06-python/commands.sh) |
| 7 | [Quiz](lessons/m11-docker-with-common-development-profiles/07-quiz/README.md) | - | read only |

### Module 12: More About Running Containers

| # | Lesson | Code files | Run it |
|---|---|---|---|
| 1 | [Restart Mode](lessons/m12-more-about-running-containers/01-restart-mode/README.md) | - | [`commands.sh`](lessons/m12-more-about-running-containers/01-restart-mode/commands.sh) |
| 2 | [Health Checks](lessons/m12-more-about-running-containers/02-health-checks/README.md) | - | [`commands.sh`](lessons/m12-more-about-running-containers/02-health-checks/commands.sh) |
| 3 | [Monitoring](lessons/m12-more-about-running-containers/03-monitoring/README.md) | 1 | [`commands.sh`](lessons/m12-more-about-running-containers/03-monitoring/commands.sh) |
| 4 | [Reclaim Your Disk](lessons/m12-more-about-running-containers/04-reclaim-your-disk/README.md) | - | [`commands.sh`](lessons/m12-more-about-running-containers/04-reclaim-your-disk/commands.sh) |
| 5 | [Orchestration Basics](lessons/m12-more-about-running-containers/05-orchestration-basics/README.md) | 3 | [`commands.sh`](lessons/m12-more-about-running-containers/05-orchestration-basics/commands.sh) |
| 6 | [Troubleshooting Common Errors](lessons/m12-more-about-running-containers/06-troubleshooting-common-errors/README.md) | - | [`commands.sh`](lessons/m12-more-about-running-containers/06-troubleshooting-common-errors/commands.sh) |
| 7 | [Quiz](lessons/m12-more-about-running-containers/07-quiz/README.md) | - | read only |
| 8 | [Conclusion](lessons/m12-more-about-running-containers/08-conclusion/README.md) | - | read only |

## What was tested

- **SnipLink API:** 13 unit tests pass (`npm test`). Every route was tested end to end against PostgreSQL 16 and Redis: create, reuse, list, stats, redirect from the database and from the cache, 400 and 404 responses, `/healthz`, and the `DATABASE_URL_FILE` secret option.
- **Language profiles:** Node.js, Python (gunicorn), Java, PHP and Go each returned all reference codes, the two 400 errors and the shared page.
- **Go `sniplink-edge`:** `go vet` and `go test` pass; the static binary and its `-healthcheck` flag work.
- **Compose:** `docker compose config` passes for `compose.yaml`, the dev and prod overrides, the `tools` profile and the secrets example.
- **Other files:** Kubernetes manifests and the workflow are valid YAML, `devcontainer.json` is valid JSON, every shell script and `commands.sh` passes `bash -n`, the slug CLIs and link checker run.

**Not tested yet:** the Docker images were not built, because Docker Hub could not be reached from the test machine. The .NET profile was not compiled (no .NET SDK there). Build each image once on a machine with Docker before publishing the course.
