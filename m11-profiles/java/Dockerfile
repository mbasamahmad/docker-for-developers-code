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
