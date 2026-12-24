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
