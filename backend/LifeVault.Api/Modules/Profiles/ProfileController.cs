using Asp.Versioning;
using LifeVault.Api.Modules.Identity;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace LifeVault.Api.Modules.Profiles;

[ApiController]
[Authorize]
[ApiVersion(1.0)]
[Route("api/v{version:apiVersion}/profiles")]
public sealed class ProfileController(
    IProfileService profileService,
    ICurrentActor currentActor) : ControllerBase
{
    /// <summary>Gets the profile associated with the authenticated identity.</summary>
    [HttpGet("me")]
    [ProducesResponseType<ProfileResponse>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<ProfileResponse>> GetMe(
        CancellationToken cancellationToken)
    {
        var profile = await profileService.GetMeAsync(
            currentActor.Subject,
            cancellationToken);
        return profile is null ? NotFound() : Ok(profile);
    }

    /// <summary>Creates or updates the current user's profile.</summary>
    [HttpPut("me")]
    [ProducesResponseType<ProfileResponse>(StatusCodes.Status200OK)]
    [ProducesResponseType<ValidationProblemDetails>(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<ProfileResponse>> UpdateMe(
        [FromBody] UpdateProfileRequest request,
        CancellationToken cancellationToken)
    {
        var profile = await profileService.UpdateMeAsync(
            currentActor.Subject,
            request,
            cancellationToken);
        return Ok(profile);
    }
}
