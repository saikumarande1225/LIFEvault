using Asp.Versioning;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace LifeVault.Api.Modules.Identity;

[ApiController]
[Authorize]
[ApiVersion(1.0)]
[Route("api/v{version:apiVersion}/identity")]
public sealed class IdentityController(ICurrentActor currentActor) : ControllerBase
{
    /// <summary>Returns the current provider-authenticated identity.</summary>
    [HttpGet("me")]
    [ProducesResponseType<IdentityResponse>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public ActionResult<IdentityResponse> GetCurrent()
    {
        return Ok(new IdentityResponse(
            currentActor.Subject,
            User.FindFirst("name")?.Value ?? User.Identity?.Name));
    }
}
