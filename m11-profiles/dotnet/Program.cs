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
