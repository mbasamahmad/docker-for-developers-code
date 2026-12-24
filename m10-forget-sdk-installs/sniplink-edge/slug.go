package main

import (
	"crypto/sha256"
	"encoding/binary"
	"fmt"
	"strings"
)

const alphabet = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"

// MinLength and MaxLength bound the short-code length SnipLink accepts.
const (
	MinLength = 4
	MaxLength = 9
)

// Slug returns the SnipLink short code for url: the first six bytes of the
// SHA-256 hash, written in base 62, padded to nine characters, and cut to length.
func Slug(url string, length int) (string, error) {
	if length < MinLength || length > MaxLength {
		return "", fmt.Errorf("length must be between %d and %d", MinLength, MaxLength)
	}
	sum := sha256.Sum256([]byte(url))
	var buf [8]byte
	copy(buf[2:], sum[:6])
	n := binary.BigEndian.Uint64(buf[:])

	var sb strings.Builder
	for n > 0 {
		sb.WriteByte(alphabet[n%62])
		n /= 62
	}
	digits := []byte(sb.String())
	for i, j := 0, len(digits)-1; i < j; i, j = i+1, j-1 {
		digits[i], digits[j] = digits[j], digits[i]
	}
	code := strings.Repeat("0", MaxLength-len(digits)) + string(digits)
	return code[MaxLength-length:], nil
}
