package workspace

import "testing"

// TestCapitalizeFirstRaisesOnlyTheFirstLetter checks the disclosure names
// the drawer shows, an empty word, a non-ASCII word and a word that is
// already capitalised.
func TestCapitalizeFirstRaisesOnlyTheFirstLetter(t *testing.T) {
	cases := map[string]string{
		"source":      "Source",
		"coordinates": "Coordinates",
		"":            "",
		"Film":        "Film",
		"élan":        "Élan",
		"a b":         "A b",
	}
	for word, want := range cases {
		if got := capitalizeFirst(word); got != want {
			t.Errorf("capitalizeFirst(%q) = %q; want %q", word, got, want)
		}
	}
}
