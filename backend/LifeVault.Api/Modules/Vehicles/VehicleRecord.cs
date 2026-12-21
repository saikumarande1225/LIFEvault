namespace LifeVault.Api.Modules.Vehicles;

public sealed class VehicleRecord
{
    public Guid Id { get; set; } = Guid.NewGuid();

    public required string OwnerSubject { get; set; }

    public required string Name { get; set; }

    public required string Make { get; set; }

    public required string Model { get; set; }

    public int? Year { get; set; }

    public string? RegistrationNumber { get; set; }

    public DateTimeOffset CreatedAtUtc { get; set; } = DateTimeOffset.UtcNow;

    public DateTimeOffset UpdatedAtUtc { get; set; } = DateTimeOffset.UtcNow;
}
