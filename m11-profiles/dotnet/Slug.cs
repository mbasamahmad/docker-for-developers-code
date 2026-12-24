using System.Security.Cryptography;
using System.Text;

/// <summary>SnipLink short codes: SHA-256, first six bytes, base 62, nine digits, cut to length.</summary>
public static class Slug
{
    private const string Alphabet = "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
    public const int MinLength = 4;
    public const int MaxLength = 9;

    public static string Of(string url, int length = 7)
    {
        if (length < MinLength || length > MaxLength)
        {
            throw new ArgumentOutOfRangeException(nameof(length), "length must be between 4 and 9");
        }

        byte[] digest = SHA256.HashData(Encoding.UTF8.GetBytes(url));
        ulong n = 0;
        for (int i = 0; i < 6; i++)
        {
            n = (n << 8) | digest[i];
        }

        var digits = new StringBuilder();
        while (n > 0)
        {
            digits.Insert(0, Alphabet[(int)(n % 62)]);
            n /= 62;
        }
        return digits.ToString().PadLeft(MaxLength, '0')[(MaxLength - length)..];
    }
}
