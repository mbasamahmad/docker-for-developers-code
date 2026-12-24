# Java

**Module 11: Docker with Common Development Profiles** · Lesson 2 · REFRESHED

*Build the slug service with the JDK in one stage and run it on a smaller JRE image in the next.*

**Run commands from:** `m11-profiles/java`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m11-profiles/java/src/sniplink/Slug.java`](../../../m11-profiles/java/src/sniplink/Slug.java)
- [`m11-profiles/java/src/sniplink/App.java`](../../../m11-profiles/java/src/sniplink/App.java)
- [`m11-profiles/java/Dockerfile`](../../../m11-profiles/java/Dockerfile)

## Code and commands, in lesson order

**File: `m11-profiles/java/src/sniplink/Slug.java`**

```java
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
```

**File: `m11-profiles/java/src/sniplink/App.java`**

```java
package sniplink;

import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpServer;
import java.io.IOException;
import java.io.OutputStream;
import java.net.InetSocketAddress;
import java.net.URLDecoder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.Map;

/** The SnipLink slug service, written with the JDK's built-in HTTP server and no libraries. */
public final class App {
    public static void main(String[] args) throws IOException {
        int port = Integer.parseInt(System.getenv().getOrDefault("PORT", "8080"));
        Path staticDir = Path.of(System.getenv().getOrDefault("STATIC_DIR", "static"));

        HttpServer server = HttpServer.create(new InetSocketAddress(port), 0);
        server.createContext("/api/slug", App::slug);
        server.createContext("/", exchange -> {
            byte[] page = Files.readAllBytes(staticDir.resolve("index.html"));
            send(exchange, 200, "text/html; charset=utf-8", page);
        });
        server.start();
        System.out.println("SnipLink (Java) listening on port " + port);
    }

    private static void slug(HttpExchange exchange) throws IOException {
        Map<String, String> query = parseQuery(exchange.getRequestURI().getRawQuery());
        String url = query.get("url");
        if (url == null || url.isBlank()) {
            json(exchange, 400, "{\"error\":\"the url query parameter is required\"}");
            return;
        }
        int length;
        try {
            length = Integer.parseInt(query.getOrDefault("length", "7"));
            String code = Slug.of(url, length);
            json(exchange, 200, String.format(
                "{\"url\":\"%s\",\"code\":\"%s\",\"length\":%d,\"runtime\":\"java\"}",
                url.replace("\\", "\\\\").replace("\"", "\\\""), code, length));
        } catch (IllegalArgumentException e) {
            json(exchange, 400, "{\"error\":\"length must be a number between 4 and 9\"}");
        }
    }

    private static Map<String, String> parseQuery(String raw) {
        Map<String, String> result = new HashMap<>();
        if (raw == null) return result;
        for (String pair : raw.split("&")) {
            String[] kv = pair.split("=", 2);
            String key = URLDecoder.decode(kv[0], StandardCharsets.UTF_8);
            String value = kv.length > 1 ? URLDecoder.decode(kv[1], StandardCharsets.UTF_8) : "";
            result.put(key, value);
        }
        return result;
    }

    private static void json(HttpExchange exchange, int status, String body) throws IOException {
        send(exchange, status, "application/json", body.getBytes(StandardCharsets.UTF_8));
    }

    private static void send(HttpExchange exchange, int status, String type, byte[] body)
            throws IOException {
        exchange.getResponseHeaders().set("Content-Type", type);
        exchange.sendResponseHeaders(status, body.length);
        try (OutputStream out = exchange.getResponseBody()) {
            out.write(body);
        }
    }
}
```

**File: `m11-profiles/java/Dockerfile`**

```dockerfile
# syntax=docker/dockerfile:1

# ---- build: compile with the full JDK ----
FROM eclipse-temurin:25-jdk AS build
WORKDIR /build
COPY src ./src
RUN javac -d classes $(find src -name "*.java") \
 && jar --create --file sniplink.jar --main-class sniplink.App -C classes .

# ---- runtime: only the JRE and the jar ----
FROM eclipse-temurin:25-jre
WORKDIR /app
COPY --from=build /build/sniplink.jar ./
COPY static ./static
USER ubuntu
EXPOSE 8080
CMD ["java", "-jar", "sniplink.jar"]
```

**Run in a terminal**

```bash
docker build -t sniplink-java .
docker run --rm -p 8080:8080 sniplink-java
```

**Run in a terminal**

```bash
curl "http://localhost:8080/api/slug?url=https://docs.docker.com/compose/"
```

**Expected output (IDs, sizes and times will differ on your machine)**

```json
{"url":"https://docs.docker.com/compose/","code":"0AQvtID","length":7,"runtime":"java"}
```

**Dockerfile snippet**

```dockerfile
COPY pom.xml ./
RUN --mount=type=cache,target=/root/.m2 mvn -q dependency:go-offline
COPY src ./src
RUN --mount=type=cache,target=/root/.m2 mvn -q package -DskipTests
```
