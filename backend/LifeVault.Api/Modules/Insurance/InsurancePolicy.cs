namespace LifeVault.Api.Modules.Insurance;

public sealed class InsurancePolicy
{
    public Guid Id { get; set; } = Guid.NewGuid();

    public required string OwnerSubject { get; set; }

    public required string PolicyName { get; set; }

    public required string ProviderName { get; set; }

    public string? PolicyReference { get; set; }

    public DateTimeOffset? RenewsAtUtc { get; set; }

    public DateTimeOffset CreatedAtUtc { get; set; } = DateTimeOffset.UtcNow;

    public DateTimeOffset UpdatedAtUtc { get; set; } = DateTimeOffset.UtcNow;
}
