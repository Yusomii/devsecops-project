package main

import (
	"encoding/json"
	"fmt"
	"net/http"
)

func main() {
	// Health check for Kubernetes Liveness/Readiness probes
	http.HandleFunc("/health", func(w http.ResponseWriter, r *http.Request) {
		w.WriteHeader(http.StatusOK)
		json.NewEncoder(w).Encode(map[string]string{"status": "UP"})
	})

	// Main application logic
	http.HandleFunc("/data", func(w http.ResponseWriter, r *http.Request) {
		json.NewEncoder(w).Encode(map[string]string{
			"project": "DevSecOps Pipeline",
			"owner":   "Nathan",
			"status":  "Secure",
		})
	})

	fmt.Println("Server starting on :8080...")
	if err := http.ListenAndServe(":8080", nil); err != nil {
		fmt.Printf("Error starting server: %s\n", err)
	}
}