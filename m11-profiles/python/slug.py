"""SnipLink short codes: SHA-256, first six bytes, base 62, nine digits, cut to length."""
import hashlib

ALPHABET = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ"
MIN_LENGTH, MAX_LENGTH = 4, 9


def slug(url: str, length: int = 7) -> str:
    if not MIN_LENGTH <= length <= MAX_LENGTH:
        raise ValueError("length must be between 4 and 9")
    n = int.from_bytes(hashlib.sha256(url.encode("utf-8")).digest()[:6], "big")
    digits = ""
    while n:
        n, rem = divmod(n, 62)
        digits = ALPHABET[rem] + digits
    return digits.rjust(MAX_LENGTH, "0")[-length:]
