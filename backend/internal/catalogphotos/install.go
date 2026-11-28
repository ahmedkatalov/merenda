// Package catalogphotos ships the menu's generated editorial photographs with
// the server so deployments do not depend on remote image hosts or manual uploads.
package catalogphotos

import (
	"context"
	"embed"
	"errors"
	"fmt"
	"io/fs"

	"merenda/backend/internal/storage"
)

//go:embed assets/*.webp
var images embed.FS

// Install copies bundled photos into uploads. Existing files, including any
// owner replacements, are never overwritten. SQL migration 0003 registers the
// media and attaches it only to products that do not already have a photograph.
func Install(ctx context.Context, store storage.Storage) (int, error) {
	entries, err := images.ReadDir("assets")
	if err != nil {
		return 0, fmt.Errorf("list catalog photos: %w", err)
	}
	installed := 0
	for _, entry := range entries {
		if err := ctx.Err(); err != nil {
			return installed, err
		}
		file, err := images.Open("assets/" + entry.Name())
		if err != nil {
			return installed, fmt.Errorf("open catalog photo: %w", err)
		}
		_, err = store.Save(ctx, "catalog-v1/"+entry.Name(), file)
		closeErr := file.Close()
		if errors.Is(err, fs.ErrExist) {
			continue
		}
		if err != nil {
			return installed, fmt.Errorf("install %s: %w", entry.Name(), err)
		}
		if closeErr != nil {
			return installed, fmt.Errorf("close %s: %w", entry.Name(), closeErr)
		}
		installed++
	}
	return installed, nil
}
