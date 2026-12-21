using System.ComponentModel.DataAnnotations;

namespace LifeVault.Api.Modules.Reminders;

/// <summary>Payload for creating a reminder record.</summary>
public sealed record CreateReminderRequest
{
    [Required, StringLength(200, MinimumLength = 1)]
    public required string Title { get; init; }

    [Required]
    public required DateTimeOffset DueAtUtc { get; init; }
}

/// <summary>A reminder record owned by the authenticated user.</summary>
public sealed record ReminderResponse(
    Guid Id,
    string Title,
    DateTimeOffset DueAtUtc,
    bool IsEnabled,
    DateTimeOffset CreatedAtUtc,
    DateTimeOffset UpdatedAtUtc);
