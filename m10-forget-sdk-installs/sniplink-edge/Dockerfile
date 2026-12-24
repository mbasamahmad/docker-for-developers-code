# syntax=docker/dockerfile:1

# ---- build: compile with the Go toolchain image ----
FROM golang:1.27-alpine AS build
WORKDIR /src
COPY go.mod ./
RUN go mod download
COPY *.go ./

# ---- test: run the unit tests (docker build --target test .) ----
FROM build AS test
RUN go test -v ./...

# ---- compile: a static binary that needs no C library ----
FROM build AS compile
RUN --mount=type=cache,target=/root/.cache/go-build \
    CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/sniplink-edge .

# ---- final: nothing but the binary ----
FROM scratch AS final
COPY --from=compile /out/sniplink-edge /sniplink-edge
USER 65532:65532
EXPOSE 8080
HEALTHCHECK --interval=10s --timeout=2s CMD ["/sniplink-edge", "-healthcheck"]
ENTRYPOINT ["/sniplink-edge"]
