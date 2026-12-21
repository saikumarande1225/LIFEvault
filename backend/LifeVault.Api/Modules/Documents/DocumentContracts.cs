using System.ComponentModel.DataAnnotations;

namespace LifeVault.Api.Modules.Documents;

/// <summary>Supported document metadata categories.</summary>
public enum DocumentCategory
{
    Identity,
    Insurance,
    Vehicle,
    Health,
    Home,
    Other,
}

/// <summary>Payload for creating a document metadata record.</summary>
public sealed record CreateDocumentRequest
{
    [Required, StringLength(200, MinimumLength = 1)]
    public required string Name { get; init; }

    [Required]
    public required DocumentCategory Category { get; init; }
}

/// <summary>Document metadata owned by the authenticated user.</summary>
public sealed record DocumentResponse(
    Guid Id,
    string Name,
    DocumentCategory Category,
    DateTimeOffset CreatedAtUtc,
    DateTimeOffset UpdatedAtUtc);
