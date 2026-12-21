using Asp.Versioning;
using LifeVault.Api.Modules.Identity;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace LifeVault.Api.Modules.Family;

[ApiController]
[Authorize]
[ApiVersion(1.0)]
[Route("api/v{version:apiVersion}/family/members")]
public sealed class FamilyController(
    IFamilyService familyService,
    ICurrentActor currentActor) : ControllerBase
{
    /// <summary>Lists family contact records owned by the current identity.</summary>
    [HttpGet]
    [ProducesResponseType<IReadOnlyList<FamilyMemberResponse>>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<IReadOnlyList<FamilyMemberResponse>>> GetOwn(
        CancellationToken cancellationToken)
    {
        return Ok(await familyService.GetOwnAsync(
            currentActor.Subject,
            cancellationToken));
    }

    /// <summary>Gets one family contact record owned by the current identity.</summary>
    [HttpGet("{id:guid}", Name = "GetFamilyMemberById")]
    [ProducesResponseType<FamilyMemberResponse>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<FamilyMemberResponse>> GetById(
        Guid id,
        CancellationToken cancellationToken)
    {
        var member = await familyService.GetByIdAsync(
            currentActor.Subject,
            id,
            cancellationToken);
        return member is null ? NotFound() : Ok(member);
    }

    /// <summary>Adds a family contact record to the current user's list.</summary>
    [HttpPost]
    [ProducesResponseType<FamilyMemberResponse>(StatusCodes.Status201Created)]
    [ProducesResponseType<ValidationProblemDetails>(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<FamilyMemberResponse>> Create(
        [FromBody] CreateFamilyMemberRequest request,
        CancellationToken cancellationToken)
    {
        var member = await familyService.CreateAsync(
            currentActor.Subject,
            request,
            cancellationToken);
        return CreatedAtAction(
            nameof(GetById),
            new { version = "1", id = member.Id },
            member);
    }

    /// <summary>Deletes a family contact record owned by the current identity.</summary>
    [HttpDelete("{id:guid}")]
    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> Delete(
        Guid id,
        CancellationToken cancellationToken)
    {
        var deleted = await familyService.DeleteAsync(
            currentActor.Subject,
            id,
            cancellationToken);
        return deleted ? NoContent() : NotFound();
    }
}
