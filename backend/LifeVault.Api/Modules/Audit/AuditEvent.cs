namespace LifeVault.Api.Modules.Audit;

public sealed class AuditEvent
{
    public Guid Id { get; set; } = Guid.NewGuid();

    public required string ActorSubject { get; set; }

    public required string Action { get; set; }

    public required string ResourceType { get; set; }

    public Guid ResourceId { get; set; }

    public DateTimeOffset HappenedAtUtc { get; set; } = DateTimeOffset.UtcNow;
}
