using Asp.Versioning;
using LifeVault.Api.Modules.Identity;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace LifeVault.Api.Modules.Insurance;

[ApiController]
[Authorize]
[ApiVersion(1.0)]
[Route("api/v{version:apiVersion}/insurance-policies")]
public sealed class InsuranceController(
    IInsuranceService insuranceService,
    ICurrentActor currentActor) : ControllerBase
{
    /// <summary>Lists insurance policies owned by the current identity.</summary>
    [HttpGet]
    [ProducesResponseType<IReadOnlyList<InsurancePolicyResponse>>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<IReadOnlyList<InsurancePolicyResponse>>> GetOwn(
        CancellationToken cancellationToken)
    {
        return Ok(await insuranceService.GetOwnAsync(
            currentActor.Subject,
            cancellationToken));
    }

    /// <summary>Gets one insurance policy owned by the current identity.</summary>
    [HttpGet("{id:guid}", Name = "GetInsurancePolicyById")]
    [ProducesResponseType<InsurancePolicyResponse>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<InsurancePolicyResponse>> GetById(
        Guid id,
        CancellationToken cancellationToken)
    {
        var policy = await insuranceService.GetByIdAsync(
            currentActor.Subject,
            id,
            cancellationToken);
        return policy is null ? NotFound() : Ok(policy);
    }

    /// <summary>Creates an insurance policy record for the current identity.</summary>
    [HttpPost]
    [ProducesResponseType<InsurancePolicyResponse>(StatusCodes.Status201Created)]
    [ProducesResponseType<ValidationProblemDetails>(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<InsurancePolicyResponse>> Create(
        [FromBody] CreateInsurancePolicyRequest request,
        CancellationToken cancellationToken)
    {
        var policy = await insuranceService.CreateAsync(
            currentActor.Subject,
            request,
            cancellationToken);
        return CreatedAtAction(
            nameof(GetById),
            new { version = "1", id = policy.Id },
            policy);
    }

    /// <summary>Deletes an insurance policy owned by the current identity.</summary>
    [HttpDelete("{id:guid}")]
    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> Delete(
        Guid id,
        CancellationToken cancellationToken)
    {
        var deleted = await insuranceService.DeleteAsync(
            currentActor.Subject,
            id,
            cancellationToken);
        return deleted ? NoContent() : NotFound();
    }
}
