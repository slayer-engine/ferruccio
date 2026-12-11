package workspace

import (
	"unicode"
	"unicode/utf8"
)

// capitalizeFirst upper-cases the first letter of a single word, which is
// all the drawer heading needs from the disclosure name.
func capitalizeFirst(word string) string {
	if word == "" {
		return word
	}
	first, size := utf8.DecodeRuneInString(word)
	return string(unicode.ToUpper(first)) + word[size:]
}
