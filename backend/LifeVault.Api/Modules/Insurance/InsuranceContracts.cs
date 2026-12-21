using System.ComponentModel.DataAnnotations;

namespace LifeVault.Api.Modules.Insurance;

/// <summary>Payload for creating an insurance policy record.</summary>
public sealed record CreateInsurancePolicyRequest
{
    [Required, StringLength(160, MinimumLength = 1)]
    public required string PolicyName { get; init; }

    [Required, StringLength(160, MinimumLength = 1)]
    public required string ProviderName { get; init; }

    [StringLength(120)]
    public string? PolicyReference { get; init; }

    public DateTimeOffset? RenewsAtUtc { get; init; }
}

/// <summary>An insurance policy record owned by the authenticated user.</summary>
public sealed record InsurancePolicyResponse(
    Guid Id,
    string PolicyName,
    string ProviderName,
    string? PolicyReference,
    DateTimeOffset? RenewsAtUtc,
    DateTimeOffset CreatedAtUtc,
    DateTimeOffset UpdatedAtUtc);
