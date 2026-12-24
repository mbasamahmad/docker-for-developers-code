<?php
declare(strict_types=1);

/** SnipLink short codes: SHA-256, first six bytes, base 62, nine digits, cut to length. */
final class Slug
{
    private const ALPHABET = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    public const MIN_LENGTH = 4;
    public const MAX_LENGTH = 9;

    public static function of(string $url, int $length = 7): string
    {
        if ($length < self::MIN_LENGTH || $length > self::MAX_LENGTH) {
            throw new InvalidArgumentException('length must be between 4 and 9');
        }
        $n = hexdec(substr(hash('sha256', $url), 0, 12));
        $digits = '';
        while ($n > 0) {
            $digits = self::ALPHABET[$n % 62] . $digits;
            $n = intdiv($n, 62);
        }
        return substr(str_pad($digits, self::MAX_LENGTH, '0', STR_PAD_LEFT), -$length);
    }
}
