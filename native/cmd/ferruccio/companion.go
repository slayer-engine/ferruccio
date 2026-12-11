package main

import (
	"github.com/slayer-engine/scrith/slayerconfig"
)

// companionSets uses the same settings and environment precedence as
// Slayer: SLAYER_SETS where the environment holds it, even empty, and
// otherwise the sets key of the settings file. A file that is refused is
// an error.
func companionSets() (string, error) {
	return slayerconfig.Lookup("SLAYER_SETS")
}
