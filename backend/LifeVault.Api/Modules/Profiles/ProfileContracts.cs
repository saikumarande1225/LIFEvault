using System.ComponentModel.DataAnnotations;

namespace LifeVault.Api.Modules.Profiles;

/// <summary>Profile fields that can be changed by the authenticated user.</summary>
public sealed record UpdateProfileRequest
{
    [Required, StringLength(160, MinimumLength = 1)]
    public required string DisplayName { get; init; }

    [EmailAddress, StringLength(320)]
    public string? EmailAddress { get; init; }
}

/// <summary>Profile details returned for the authenticated user.</summary>
public sealed record ProfileResponse(
    Guid Id,
    string DisplayName,
    string? EmailAddress,
    DateTimeOffset CreatedAtUtc,
    DateTimeOffset UpdatedAtUtc);
