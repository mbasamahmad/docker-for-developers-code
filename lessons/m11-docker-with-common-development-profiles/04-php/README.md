# PHP

**Module 11: Docker with Common Development Profiles** · Lesson 4 · REFRESHED

*Serve the slug service with Apache and PHP 8.6, running as an unprivileged user.*

**Run commands from:** `m11-profiles/php`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m11-profiles/php/src/Slug.php`](../../../m11-profiles/php/src/Slug.php)
- [`m11-profiles/php/public/router.php`](../../../m11-profiles/php/public/router.php)
- [`m11-profiles/php/apache-sniplink.conf`](../../../m11-profiles/php/apache-sniplink.conf)
- [`m11-profiles/php/Dockerfile`](../../../m11-profiles/php/Dockerfile)

## Code and commands, in lesson order

**File: `m11-profiles/php/src/Slug.php`**

```php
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
```

**File: `m11-profiles/php/public/router.php`**

```php
<?php
declare(strict_types=1);

require __DIR__ . '/../src/Slug.php';

$path = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);

if ($path !== '/api/slug') {
    header('Content-Type: text/html; charset=utf-8');
    readfile(__DIR__ . '/index.html');
    return;
}

header('Content-Type: application/json');
$url = $_GET['url'] ?? '';
if ($url === '') {
    http_response_code(400);
    echo json_encode(['error' => 'the url query parameter is required']);
    return;
}

$length = filter_var($_GET['length'] ?? 7, FILTER_VALIDATE_INT);
try {
    if ($length === false) {
        throw new InvalidArgumentException('length must be a number');
    }
    $code = Slug::of($url, $length);
} catch (InvalidArgumentException $e) {
    http_response_code(400);
    echo json_encode(['error' => 'length must be a number between 4 and 9']);
    return;
}

echo json_encode(
    ['url' => $url, 'code' => $code, 'length' => $length, 'runtime' => 'php'],
    JSON_UNESCAPED_SLASHES
);
```

**File: `m11-profiles/php/apache-sniplink.conf`**

```apache
# Listen on 8080 so Apache can run as the unprivileged www-data user.
Listen 8080
<VirtualHost *:8080>
    DocumentRoot /var/www/html/public
    <Directory /var/www/html/public>
        AllowOverride None
        Require all granted
        DirectoryIndex index.html
        FallbackResource /router.php
    </Directory>
</VirtualHost>
```

**File: `m11-profiles/php/Dockerfile`**

```dockerfile
# syntax=docker/dockerfile:1
FROM php:8.6-apache
# Drop the default port 80 site and use our 8080 site instead.
RUN sed -i 's/^Listen 80$//' /etc/apache2/ports.conf \
 && a2dissite 000-default
COPY apache-sniplink.conf /etc/apache2/sites-available/sniplink.conf
RUN a2ensite sniplink
COPY src/ /var/www/html/src/
COPY public/ /var/www/html/public/
USER www-data
EXPOSE 8080
```

**Run in a terminal**

```bash
docker build -t sniplink-php .
docker run --rm -p 8080:8080 sniplink-php
curl "http://localhost:8080/api/slug?url=https://docs.docker.com/compose/"
```

**Expected output (IDs, sizes and times will differ on your machine)**

```json
{"url":"https://docs.docker.com/compose/","code":"0AQvtID","length":7,"runtime":"php"}
```

**Dockerfile snippet**

```dockerfile
RUN apt-get update \
 && apt-get install -y --no-install-recommends libpq-dev \
 && docker-php-ext-install pdo_pgsql \
 && rm -rf /var/lib/apt/lists/*
```
