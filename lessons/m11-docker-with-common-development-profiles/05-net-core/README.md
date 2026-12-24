# .NET Core

**Module 11: Docker with Common Development Profiles** · Lesson 5 · REFRESHED

*Build the slug service as an ASP.NET Core minimal API and run it on the small ASP.NET runtime image.*

**Run commands from:** `m11-profiles/dotnet`

Run every step at once with `bash commands.sh` from anywhere, or copy the commands below one at a time.

## Files used in this lesson

- [`m11-profiles/dotnet/SnipLink.csproj`](../../../m11-profiles/dotnet/SnipLink.csproj)
- [`m11-profiles/dotnet/Slug.cs`](../../../m11-profiles/dotnet/Slug.cs)
- [`m11-profiles/dotnet/Program.cs`](../../../m11-profiles/dotnet/Program.cs)
- [`m11-profiles/dotnet/.dockerignore`](../../../m11-profiles/dotnet/.dockerignore)
- [`m11-profiles/dotnet/Dockerfile`](../../../m11-profiles/dotnet/Dockerfile)

## Code and commands, in lesson order

**File: `m11-profiles/dotnet/SnipLink.csproj`**

```xml
<Project Sdk="Microsoft.NET.Sdk.Web">
  <PropertyGroup>
    <TargetFramework>net10.0</TargetFramework>
    <Nullable>enable</Nullable>
    <ImplicitUsings>enable</ImplicitUsings>
    <Authors>Mian Basam Ahmad</Authors>
  </PropertyGroup>
</Project>
```

**File: `m11-profiles/dotnet/Slug.cs`**

```c\#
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
```

**File: `m11-profiles/dotnet/Program.cs`**

```c\#
var builder = WebApplication.CreateBuilder(args);
var app = builder.Build();

app.UseDefaultFiles();
app.UseStaticFiles();

app.MapGet("/api/slug", (string? url, int? length) =>
{
    if (string.IsNullOrWhiteSpace(url))
    {
        return Results.BadRequest(new { error = "the url query parameter is required" });
    }

    int size = length ?? 7;
    if (size < Slug.MinLength || size > Slug.MaxLength)
    {
        return Results.BadRequest(new { error = "length must be a number between 4 and 9" });
    }

    return Results.Ok(new { url, code = Slug.Of(url, size), length = size, runtime = "dotnet" });
});

app.Run();
```

**File: `m11-profiles/dotnet/.dockerignore`**

```text
bin/
obj/
Dockerfile
.dockerignore
```

**File: `m11-profiles/dotnet/Dockerfile`**

```dockerfile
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
```

**Run in a terminal**

```bash
docker build -t sniplink-dotnet .
docker run --rm -p 8080:8080 sniplink-dotnet
curl "http://localhost:8080/api/slug?url=https://example.com&length=9"
```

**Expected output (IDs, sizes and times will differ on your machine)**

```json
{"url":"https://example.com","code":"050d8VzSQ","length":9,"runtime":"dotnet"}
```
