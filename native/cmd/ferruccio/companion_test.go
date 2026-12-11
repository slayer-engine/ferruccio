package main

import (
	"os"
	"path/filepath"
	"strings"
	"testing"
)

// TestCompanionSetsOverridesAndRefusal: a variable of the same name wins
// over the file, a missing file reads as nothing set, and a refused file
// is an error naming it.
func TestCompanionSetsOverridesAndRefusal(t *testing.T) {
	directory := t.TempDir()
	config := filepath.Join(directory, "config")
	if err := os.WriteFile(config, []byte("sets /srv/file-sets\n"), 0600); err != nil {
		t.Fatal(err)
	}
	t.Setenv("SLAYER_CONFIG", config)
	t.Setenv("SLAYER_SETS", "/srv/env-sets")
	if got, err := companionSets(); err != nil || got != "/srv/env-sets" {
		t.Fatalf("the variable gave %q, %v", got, err)
	}
	t.Setenv("SLAYER_CONFIG", filepath.Join(directory, "absent"))
	if err := os.Unsetenv("SLAYER_SETS"); err != nil {
		t.Fatal(err)
	}
	if got, err := companionSets(); err != nil || got != "" {
		t.Fatalf("a missing file gave %q, %v", got, err)
	}
	if err := os.WriteFile(config, []byte("bogus-key 1\n"), 0600); err != nil {
		t.Fatal(err)
	}
	t.Setenv("SLAYER_CONFIG", config)
	if _, err := companionSets(); err == nil || !strings.Contains(err.Error(), config) {
		t.Fatalf("a refused file gave %v; want an error naming %s", err, config)
	}
}

func TestCompanionSetsUsesSlayerSettings(t *testing.T) {
	directory := t.TempDir()
	config := filepath.Join(directory, "config")
	library := filepath.Join(directory, "slayer-sets")
	if err := os.WriteFile(config, []byte("sets "+library+"\n"), 0600); err != nil {
		t.Fatal(err)
	}
	t.Setenv("SLAYER_CONFIG", config)
	t.Setenv("SLAYER_SETS", "")
	if got, err := companionSets(); err != nil || got != "" {
		t.Fatalf("empty setting override = %q, %v", got, err)
	}
	if err := os.Unsetenv("SLAYER_SETS"); err != nil {
		t.Fatal(err)
	}
	if got, err := companionSets(); err != nil || got != library {
		t.Fatalf("configured library = %q, %v", got, err)
	}
}
