using Asp.Versioning;
using LifeVault.Api.Modules.Identity;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace LifeVault.Api.Modules.Vehicles;

[ApiController]
[Authorize]
[ApiVersion(1.0)]
[Route("api/v{version:apiVersion}/vehicles")]
public sealed class VehiclesController(
    IVehicleService vehicleService,
    ICurrentActor currentActor) : ControllerBase
{
    /// <summary>Lists vehicles owned by the current identity.</summary>
    [HttpGet]
    [ProducesResponseType<IReadOnlyList<VehicleResponse>>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<IReadOnlyList<VehicleResponse>>> GetOwn(
        CancellationToken cancellationToken)
    {
        return Ok(await vehicleService.GetOwnAsync(
            currentActor.Subject,
            cancellationToken));
    }

    /// <summary>Gets one vehicle owned by the current identity.</summary>
    [HttpGet("{id:guid}", Name = "GetVehicleById")]
    [ProducesResponseType<VehicleResponse>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<VehicleResponse>> GetById(
        Guid id,
        CancellationToken cancellationToken)
    {
        var vehicle = await vehicleService.GetByIdAsync(
            currentActor.Subject,
            id,
            cancellationToken);
        return vehicle is null ? NotFound() : Ok(vehicle);
    }

    /// <summary>Creates a vehicle record for the current identity.</summary>
    [HttpPost]
    [ProducesResponseType<VehicleResponse>(StatusCodes.Status201Created)]
    [ProducesResponseType<ValidationProblemDetails>(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<VehicleResponse>> Create(
        [FromBody] CreateVehicleRequest request,
        CancellationToken cancellationToken)
    {
        var vehicle = await vehicleService.CreateAsync(
            currentActor.Subject,
            request,
            cancellationToken);
        return CreatedAtAction(
            nameof(GetById),
            new { version = "1", id = vehicle.Id },
            vehicle);
    }

    /// <summary>Deletes a vehicle owned by the current identity.</summary>
    [HttpDelete("{id:guid}")]
    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> Delete(
        Guid id,
        CancellationToken cancellationToken)
    {
        var deleted = await vehicleService.DeleteAsync(
            currentActor.Subject,
            id,
            cancellationToken);
        return deleted ? NoContent() : NotFound();
    }
}
