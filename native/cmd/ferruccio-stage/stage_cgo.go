//go:build cgo

package main

import (
	"context"

	"github.com/slayer-engine/ferruccio/native/internal/stagewire"
	"github.com/slayer-engine/ferruccio/native/internal/workspace"
	"github.com/slayer-engine/scrith/slayerconfig"
	"github.com/slayer-engine/slayer/job"
	"github.com/slayer-engine/slayer/session"
)

// stage runs Slayer staging inside this short-lived helper process.
func stage(ctx context.Context, path, source, kind string, camera stagewire.Camera, detail string) (stagewire.Snapshot, error) {
	stamp, err := session.Stamped("", "", "", "").Reading(slayerconfig.NewReader())
	if err != nil {
		return stagewire.Snapshot{}, err
	}
	return workspace.StageDetailSnapshot(ctx, stamp, path, source, kind, camera, detail)
}

// filmPresets exposes the producer's output-size table to the app.
func filmPresets() ([]stagewire.FilmPreset, error) {
	var result []stagewire.FilmPreset
	for _, preset := range job.Presets() {
		width, height := preset.Size()
		result = append(result, stagewire.FilmPreset{Name: preset.Name(), Width: width, Height: height})
	}
	return result, nil
}
