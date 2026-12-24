# Multi-Stage Dockerfiles

**Module 10: Forget SDK Installs** · Lesson 3 · REFRESHED

*Use several build stages so the final image holds only your program, not the tools that built it.*

**Run commands from:** `m10-forget-sdk-installs/sniplink-edge`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m10-forget-sdk-installs/sniplink-edge/slug.go`](../../../m10-forget-sdk-installs/sniplink-edge/slug.go)
- [`m10-forget-sdk-installs/sniplink-edge/main.go`](../../../m10-forget-sdk-installs/sniplink-edge/main.go)
- [`m10-forget-sdk-installs/sniplink-edge/main_test.go`](../../../m10-forget-sdk-installs/sniplink-edge/main_test.go)
- [`m10-forget-sdk-installs/sniplink-edge/Dockerfile`](../../../m10-forget-sdk-installs/sniplink-edge/Dockerfile)

## Code and commands, in lesson order

**File: `m10-forget-sdk-installs/sniplink-edge/slug.go`**

```go
package main

import (
	"crypto/sha256"
	"encoding/binary"
	"fmt"
	"strings"
)

const alphabet = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"

// MinLength and MaxLength bound the short-code length SnipLink accepts.
const (
	MinLength = 4
	MaxLength = 9
)

// Slug returns the SnipLink short code for url: the first six bytes of the
// SHA-256 hash, written in base 62, padded to nine characters, and cut to length.
func Slug(url string, length int) (string, error) {
	if length < MinLength || length > MaxLength {
		return "", fmt.Errorf("length must be between %d and %d", MinLength, MaxLength)
	}
	sum := sha256.Sum256([]byte(url))
	var buf [8]byte
	copy(buf[2:], sum[:6])
	n := binary.BigEndian.Uint64(buf[:])

	var sb strings.Builder
	for n > 0 {
		sb.WriteByte(alphabet[n%62])
		n /= 62
	}
	digits := []byte(sb.String())
	for i, j := 0, len(digits)-1; i < j; i, j = i+1, j-1 {
		digits[i], digits[j] = digits[j], digits[i]
	}
	code := strings.Repeat("0", MaxLength-len(digits)) + string(digits)
	return code[MaxLength-length:], nil
}
```

**File: `m10-forget-sdk-installs/sniplink-edge/main.go`**

```go
// sniplink-edge is a tiny, dependency-free HTTP service that computes SnipLink short codes.
package main

import (
	"encoding/json"
	"flag"
	"log"
	"net/http"
	"os"
	"strconv"
)

type slugResponse struct {
	URL     string `json:"url"`
	Code    string `json:"code"`
	Length  int    `json:"length"`
	Runtime string `json:"runtime"`
}

func writeJSON(w http.ResponseWriter, status int, body any) {
	w.Header().Set("Content-Type", "application/json")
	w.WriteHeader(status)
	json.NewEncoder(w).Encode(body)
}

func slugHandler(w http.ResponseWriter, r *http.Request) {
	url := r.URL.Query().Get("url")
	if url == "" {
		writeJSON(w, http.StatusBadRequest, map[string]string{"error": "the url query parameter is required"})
		return
	}
	length := 7
	if raw := r.URL.Query().Get("length"); raw != "" {
		n, err := strconv.Atoi(raw)
		if err != nil {
			writeJSON(w, http.StatusBadRequest, map[string]string{"error": "length must be a number"})
			return
		}
		length = n
	}
	code, err := Slug(url, length)
	if err != nil {
		writeJSON(w, http.StatusBadRequest, map[string]string{"error": err.Error()})
		return
	}
	writeJSON(w, http.StatusOK, slugResponse{URL: url, Code: code, Length: length, Runtime: "go"})
}

func newMux() *http.ServeMux {
	mux := http.NewServeMux()
	mux.HandleFunc("GET /api/slug", slugHandler)
	mux.HandleFunc("GET /healthz", func(w http.ResponseWriter, r *http.Request) {
		writeJSON(w, http.StatusOK, map[string]string{"status": "ok"})
	})
	return mux
}

func main() {
	healthcheck := flag.Bool("healthcheck", false, "call /healthz and exit 0 if the service is healthy")
	flag.Parse()

	port := os.Getenv("PORT")
	if port == "" {
		port = "8080"
	}

	// A scratch image has no shell or curl, so the binary checks itself.
	if *healthcheck {
		res, err := http.Get("http://127.0.0.1:" + port + "/healthz")
		if err != nil || res.StatusCode != http.StatusOK {
			os.Exit(1)
		}
		os.Exit(0)
	}

	log.Printf("sniplink-edge listening on :%s", port)
	log.Fatal(http.ListenAndServe(":"+port, newMux()))
}
```

**File: `m10-forget-sdk-installs/sniplink-edge/main_test.go`**

```go
package main

import (
	"net/http"
	"net/http/httptest"
	"strings"
	"testing"
)

func TestSlugReferenceValues(t *testing.T) {
	cases := []struct {
		url    string
		length int
		want   string
	}{
		{"https://example.com", 7, "0d8VzSQ"},
		{"https://example.com", 4, "VzSQ"},
		{"https://example.com", 9, "050d8VzSQ"},
		{"https://docs.docker.com/compose/", 7, "0AQvtID"},
	}
	for _, c := range cases {
		got, err := Slug(c.url, c.length)
		if err != nil || got != c.want {
			t.Errorf("Slug(%q, %d) = %q, %v; want %q", c.url, c.length, got, err, c.want)
		}
	}
}

func TestSlugRejectsBadLength(t *testing.T) {
	for _, n := range []int{3, 10} {
		if _, err := Slug("https://example.com", n); err == nil {
			t.Errorf("Slug with length %d should fail", n)
		}
	}
}

func TestSlugEndpoint(t *testing.T) {
	rec := httptest.NewRecorder()
	newMux().ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/api/slug?url=https://example.com", nil))
	if rec.Code != http.StatusOK || !strings.Contains(rec.Body.String(), `"code":"0d8VzSQ"`) {
		t.Fatalf("got %d %s", rec.Code, rec.Body.String())
	}
	rec = httptest.NewRecorder()
	newMux().ServeHTTP(rec, httptest.NewRequest(http.MethodGet, "/api/slug", nil))
	if rec.Code != http.StatusBadRequest {
		t.Fatalf("missing url: got %d", rec.Code)
	}
}
```

**File: `m10-forget-sdk-installs/sniplink-edge/Dockerfile`**

```dockerfile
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
```

**Run in a terminal**

```bash
docker build -t sniplink-edge:1.0.0 .
docker run -d --name edge -p 8080:8080 sniplink-edge:1.0.0
curl "localhost:8080/api/slug?url=https://example.com&length=9"
```

**Expected output (IDs, sizes and times will differ on your machine)**

```text
{"url":"https://example.com","code":"050d8VzSQ","length":9,"runtime":"go"}
```

**Run in a terminal**

```bash
docker build --target build -t sniplink-edge:build .
docker image ls sniplink-edge
```
