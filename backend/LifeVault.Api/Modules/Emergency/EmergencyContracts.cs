using System.ComponentModel.DataAnnotations;

namespace LifeVault.Api.Modules.Emergency;

/// <summary>Payload for creating an emergency contact.</summary>
public sealed record CreateEmergencyContactRequest
{
    [Required, StringLength(160, MinimumLength = 1)]
    public required string DisplayName { get; init; }

    [Required, StringLength(80, MinimumLength = 1)]
    public required string Relationship { get; init; }

    [Required, StringLength(40, MinimumLength = 3)]
    public required string PhoneNumber { get; init; }
}

/// <summary>An emergency contact record owned by the authenticated user.</summary>
public sealed record EmergencyContactResponse(
    Guid Id,
    string DisplayName,
    string Relationship,
    string PhoneNumber,
    DateTimeOffset CreatedAtUtc,
    DateTimeOffset UpdatedAtUtc);
