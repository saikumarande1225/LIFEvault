using Asp.Versioning;
using LifeVault.Api.Modules.Identity;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace LifeVault.Api.Modules.Emergency;

[ApiController]
[Authorize]
[ApiVersion(1.0)]
[Route("api/v{version:apiVersion}/emergency-contacts")]
public sealed class EmergencyContactsController(
    IEmergencyContactService emergencyContactService,
    ICurrentActor currentActor) : ControllerBase
{
    /// <summary>Lists emergency contacts owned by the current identity.</summary>
    [HttpGet]
    [ProducesResponseType<IReadOnlyList<EmergencyContactResponse>>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<IReadOnlyList<EmergencyContactResponse>>> GetOwn(
        CancellationToken cancellationToken)
    {
        return Ok(await emergencyContactService.GetOwnAsync(
            currentActor.Subject,
            cancellationToken));
    }

    /// <summary>Gets one emergency contact owned by the current identity.</summary>
    [HttpGet("{id:guid}", Name = "GetEmergencyContactById")]
    [ProducesResponseType<EmergencyContactResponse>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<EmergencyContactResponse>> GetById(
        Guid id,
        CancellationToken cancellationToken)
    {
        var contact = await emergencyContactService.GetByIdAsync(
            currentActor.Subject,
            id,
            cancellationToken);
        return contact is null ? NotFound() : Ok(contact);
    }

    /// <summary>Creates an emergency contact for the current identity.</summary>
    [HttpPost]
    [ProducesResponseType<EmergencyContactResponse>(StatusCodes.Status201Created)]
    [ProducesResponseType<ValidationProblemDetails>(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<EmergencyContactResponse>> Create(
        [FromBody] CreateEmergencyContactRequest request,
        CancellationToken cancellationToken)
    {
        var contact = await emergencyContactService.CreateAsync(
            currentActor.Subject,
            request,
            cancellationToken);
        return CreatedAtAction(
            nameof(GetById),
            new { version = "1", id = contact.Id },
            contact);
    }

    /// <summary>Deletes an emergency contact owned by the current identity.</summary>
    [HttpDelete("{id:guid}")]
    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> Delete(
        Guid id,
        CancellationToken cancellationToken)
    {
        var deleted = await emergencyContactService.DeleteAsync(
            currentActor.Subject,
            id,
            cancellationToken);
        return deleted ? NoContent() : NotFound();
    }
}
