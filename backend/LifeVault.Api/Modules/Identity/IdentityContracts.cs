namespace LifeVault.Api.Modules.Identity;

/// <summary>Describes the authenticated identity supplied by the configured provider.</summary>
public sealed record IdentityResponse(string Subject, string? DisplayName);
