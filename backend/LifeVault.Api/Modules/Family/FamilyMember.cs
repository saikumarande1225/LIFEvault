namespace LifeVault.Api.Modules.Family;

public sealed class FamilyMember
{
    public Guid Id { get; set; } = Guid.NewGuid();

    public required string OwnerSubject { get; set; }

    public required string DisplayName { get; set; }

    public required string Relationship { get; set; }

    public string? EmailAddress { get; set; }

    public DateTimeOffset CreatedAtUtc { get; set; } = DateTimeOffset.UtcNow;

    public DateTimeOffset UpdatedAtUtc { get; set; } = DateTimeOffset.UtcNow;
}
