namespace LifeVault.Api.Modules.Profiles;

public sealed class UserProfile
{
    public Guid Id { get; set; } = Guid.NewGuid();

    public required string IdentitySubject { get; set; }

    public required string DisplayName { get; set; }

    public string? EmailAddress { get; set; }

    public DateTimeOffset CreatedAtUtc { get; set; } = DateTimeOffset.UtcNow;

    public DateTimeOffset UpdatedAtUtc { get; set; } = DateTimeOffset.UtcNow;
}
