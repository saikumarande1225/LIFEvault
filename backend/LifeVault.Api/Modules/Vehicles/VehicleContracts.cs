using System.ComponentModel.DataAnnotations;

namespace LifeVault.Api.Modules.Vehicles;

/// <summary>Payload for creating a vehicle record.</summary>
public sealed record CreateVehicleRequest
{
    [Required, StringLength(120, MinimumLength = 1)]
    public required string Name { get; init; }

    [Required, StringLength(100, MinimumLength = 1)]
    public required string Make { get; init; }

    [Required, StringLength(100, MinimumLength = 1)]
    public required string Model { get; init; }

    [Range(1886, 2200)]
    public int? Year { get; init; }

    [StringLength(40)]
    public string? RegistrationNumber { get; init; }
}

/// <summary>A vehicle record owned by the authenticated user.</summary>
public sealed record VehicleResponse(
    Guid Id,
    string Name,
    string Make,
    string Model,
    int? Year,
    string? RegistrationNumber,
    DateTimeOffset CreatedAtUtc,
    DateTimeOffset UpdatedAtUtc);
