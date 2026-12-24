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
