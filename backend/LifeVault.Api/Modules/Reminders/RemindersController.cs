using Asp.Versioning;
using LifeVault.Api.Modules.Identity;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace LifeVault.Api.Modules.Reminders;

[ApiController]
[Authorize]
[ApiVersion(1.0)]
[Route("api/v{version:apiVersion}/reminders")]
public sealed class RemindersController(
    IReminderService reminderService,
    ICurrentActor currentActor) : ControllerBase
{
    /// <summary>Lists reminder records owned by the current identity.</summary>
    [HttpGet]
    [ProducesResponseType<IReadOnlyList<ReminderResponse>>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<IReadOnlyList<ReminderResponse>>> GetOwn(
        CancellationToken cancellationToken)
    {
        return Ok(await reminderService.GetOwnAsync(
            currentActor.Subject,
            cancellationToken));
    }

    /// <summary>Gets one reminder record owned by the current identity.</summary>
    [HttpGet("{id:guid}", Name = "GetReminderById")]
    [ProducesResponseType<ReminderResponse>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<ReminderResponse>> GetById(
        Guid id,
        CancellationToken cancellationToken)
    {
        var reminder = await reminderService.GetByIdAsync(
            currentActor.Subject,
            id,
            cancellationToken);
        return reminder is null ? NotFound() : Ok(reminder);
    }

    /// <summary>Creates a reminder record for the current identity.</summary>
    [HttpPost]
    [ProducesResponseType<ReminderResponse>(StatusCodes.Status201Created)]
    [ProducesResponseType<ValidationProblemDetails>(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<ReminderResponse>> Create(
        [FromBody] CreateReminderRequest request,
        CancellationToken cancellationToken)
    {
        var reminder = await reminderService.CreateAsync(
            currentActor.Subject,
            request,
            cancellationToken);
        return CreatedAtAction(
            nameof(GetById),
            new { version = "1", id = reminder.Id },
            reminder);
    }

    /// <summary>Deletes a reminder owned by the current identity.</summary>
    [HttpDelete("{id:guid}")]
    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> Delete(
        Guid id,
        CancellationToken cancellationToken)
    {
        var deleted = await reminderService.DeleteAsync(
            currentActor.Subject,
            id,
            cancellationToken);
        return deleted ? NoContent() : NotFound();
    }
}
