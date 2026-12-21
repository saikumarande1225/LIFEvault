using Asp.Versioning;
using LifeVault.Api.Modules.Identity;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace LifeVault.Api.Modules.Audit;

[ApiController]
[Authorize]
[ApiVersion(1.0)]
[Route("api/v{version:apiVersion}/audit-events")]
public sealed class AuditController(
    IAuditQueryService auditQueryService,
    ICurrentActor currentActor) : ControllerBase
{
    /// <summary>Lists recent audit events for the current identity.</summary>
    [HttpGet]
    [ProducesResponseType<IReadOnlyList<AuditEventResponse>>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<IReadOnlyList<AuditEventResponse>>> GetOwn(
        [FromQuery] int limit = 50,
        CancellationToken cancellationToken = default)
    {
        if (limit is < 1 or > 100)
        {
            ModelState.AddModelError(nameof(limit), "Limit must be between 1 and 100.");
            return ValidationProblem(ModelState);
        }

        var events = await auditQueryService.GetOwnEventsAsync(
            currentActor.Subject,
            limit,
            cancellationToken);
        return Ok(events);
    }
}
