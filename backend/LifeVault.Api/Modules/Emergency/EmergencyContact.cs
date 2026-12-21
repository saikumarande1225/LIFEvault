namespace LifeVault.Api.Modules.Emergency;

public sealed class EmergencyContact
{
    public Guid Id { get; set; } = Guid.NewGuid();

    public required string OwnerSubject { get; set; }

    public required string DisplayName { get; set; }

    public required string Relationship { get; set; }

    public required string PhoneNumber { get; set; }

    public DateTimeOffset CreatedAtUtc { get; set; } = DateTimeOffset.UtcNow;

    public DateTimeOffset UpdatedAtUtc { get; set; } = DateTimeOffset.UtcNow;
}
