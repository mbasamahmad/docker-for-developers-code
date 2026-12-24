# syntax=docker/dockerfile:1

# ---- build: restore and publish with the .NET SDK ----
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
COPY SnipLink.csproj ./
RUN dotnet restore
COPY . .
RUN dotnet publish -c Release -o /app --no-restore

# ---- runtime: the small ASP.NET Core image ----
FROM mcr.microsoft.com/dotnet/aspnet:10.0-alpine
WORKDIR /app
COPY --from=build /app ./
# .NET 8 and later images listen on port 8080 and define a non-root user.
USER $APP_UID
EXPOSE 8080
ENTRYPOINT ["dotnet", "SnipLink.dll"]
