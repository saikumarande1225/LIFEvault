using System.ComponentModel.DataAnnotations;

namespace LifeVault.Api.Modules.Family;

/// <summary>Payload for adding a family contact to the current user's list.</summary>
public sealed record CreateFamilyMemberRequest
{
    [Required, StringLength(160, MinimumLength = 1)]
    public required string DisplayName { get; init; }

    [Required, StringLength(80, MinimumLength = 1)]
    public required string Relationship { get; init; }

    [EmailAddress, StringLength(320)]
    public string? EmailAddress { get; init; }
}

/// <summary>A family contact record owned by the authenticated user.</summary>
public sealed record FamilyMemberResponse(
    Guid Id,
    string DisplayName,
    string Relationship,
    string? EmailAddress,
    DateTimeOffset CreatedAtUtc,
    DateTimeOffset UpdatedAtUtc);
