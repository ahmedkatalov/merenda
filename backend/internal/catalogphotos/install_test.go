package catalogphotos

import (
	"bytes"
	"context"
	"errors"
	"os"
	"path/filepath"
	"testing"

	"merenda/backend/internal/storage"
)

func TestInstallPreservesExistingFilesAndRestoresMissingFiles(t *testing.T) {
	store, err := storage.NewLocal(t.TempDir(), "/uploads")
	if err != nil {
		t.Fatal(err)
	}
	entries, err := images.ReadDir("assets")
	if err != nil || len(entries) < 2 {
		t.Fatalf("missing bundled photos: %v", err)
	}
	existing := "catalog-v1/" + entries[0].Name()
	const replacement = "owner-provided-file"
	if _, err := store.Save(t.Context(), existing, bytes.NewBufferString(replacement)); err != nil {
		t.Fatal(err)
	}
	installed, err := Install(t.Context(), store)
	if err != nil || installed != len(entries)-1 {
		t.Fatalf("installed %d, want %d: %v", installed, len(entries)-1, err)
	}
	data, err := os.ReadFile(filepath.Join(store.Root(), existing))
	if err != nil || string(data) != replacement {
		t.Fatalf("existing file overwritten: %v", err)
	}
	installed, err = Install(t.Context(), store)
	if err != nil || installed != 0 {
		t.Fatalf("second install was not idempotent: %d, %v", installed, err)
	}
	restored := "catalog-v1/" + entries[1].Name()
	if err := store.Delete(t.Context(), restored); err != nil {
		t.Fatal(err)
	}
	installed, err = Install(t.Context(), store)
	if err != nil || installed != 1 {
		t.Fatalf("missing photo not restored: %d, %v", installed, err)
	}
	want, _ := images.ReadFile("assets/" + entries[1].Name())
	got, err := os.ReadFile(filepath.Join(store.Root(), restored))
	if err != nil || !bytes.Equal(got, want) {
		t.Fatalf("restored photo differs from bundled asset: %v", err)
	}
}

func TestInstallHonorsCancellation(t *testing.T) {
	store, err := storage.NewLocal(t.TempDir(), "/uploads")
	if err != nil {
		t.Fatal(err)
	}
	ctx, cancel := context.WithCancel(t.Context())
	cancel()
	installed, err := Install(ctx, store)
	if installed != 0 || !errors.Is(err, context.Canceled) {
		t.Fatalf("unexpected result after cancellation: %d, %v", installed, err)
	}
}
