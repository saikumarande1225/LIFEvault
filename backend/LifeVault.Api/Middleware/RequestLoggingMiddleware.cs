using System.Diagnostics;

namespace LifeVault.Api.Middleware;

public sealed class RequestLoggingMiddleware(
    RequestDelegate next,
    ILogger<RequestLoggingMiddleware> logger)
{
    public async Task InvokeAsync(HttpContext context)
    {
        var stopwatch = Stopwatch.StartNew();
        try
        {
            await next(context);
        }
        finally
        {
            logger.LogInformation(
                "HTTP {Method} {Endpoint} returned {StatusCode} in {ElapsedMilliseconds} ms",
                context.Request.Method,
                context.GetEndpoint()?.DisplayName ?? "unmatched",
                context.Response.StatusCode,
                stopwatch.ElapsedMilliseconds);
        }
    }
}
