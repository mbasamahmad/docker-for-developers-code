package sniplink;

import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;

/** Computes SnipLink short codes: SHA-256, first six bytes, base 62, nine digits, cut to length. */
public final class Slug {
    private static final String ALPHABET =
        "0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
    public static final int MIN_LENGTH = 4;
    public static final int MAX_LENGTH = 9;

    private Slug() {}

    public static String of(String url, int length) {
        if (length < MIN_LENGTH || length > MAX_LENGTH) {
            throw new IllegalArgumentException("length must be between 4 and 9");
        }
        try {
            byte[] digest = MessageDigest.getInstance("SHA-256")
                .digest(url.getBytes(StandardCharsets.UTF_8));
            long n = new BigInteger(1, Arrays.copyOf(digest, 6)).longValue();
            StringBuilder sb = new StringBuilder();
            while (n > 0) {
                sb.append(ALPHABET.charAt((int) (n % 62)));
                n /= 62;
            }
            String code = "0".repeat(MAX_LENGTH - sb.length()) + sb.reverse();
            return code.substring(MAX_LENGTH - length);
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException(e);
        }
    }
}
