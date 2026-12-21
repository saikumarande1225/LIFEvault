using System.Security.Claims;
using Microsoft.AspNetCore.Http;

namespace LifeVault.Api.Modules.Identity;

public sealed class CurrentActor(IHttpContextAccessor httpContextAccessor)
    : ICurrentActor
{
    public string Subject
    {
        get
        {
            var principal = httpContextAccessor.HttpContext?.User;
            var subject = principal?.FindFirst("sub")?.Value
                ?? principal?.FindFirst(ClaimTypes.NameIdentifier)?.Value;

            if (string.IsNullOrWhiteSpace(subject))
            {
                throw new UnauthorizedAccessException(
                    "The authenticated identity has no subject claim.");
            }

            return subject;
        }
    }
}
