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
