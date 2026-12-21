namespace LifeVault.Api.Modules.Audit;

/// <summary>A minimal audit event for the authenticated actor.</summary>
public sealed record AuditEventResponse(
    Guid Id,
    string Action,
    string ResourceType,
    Guid ResourceId,
    DateTimeOffset HappenedAtUtc);
