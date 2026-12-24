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
