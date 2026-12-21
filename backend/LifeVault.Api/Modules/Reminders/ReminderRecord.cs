namespace LifeVault.Api.Modules.Reminders;

public sealed class ReminderRecord
{
    public Guid Id { get; set; } = Guid.NewGuid();

    public required string OwnerSubject { get; set; }

    public required string Title { get; set; }

    public DateTimeOffset DueAtUtc { get; set; }

    public bool IsEnabled { get; set; } = true;

    public DateTimeOffset CreatedAtUtc { get; set; } = DateTimeOffset.UtcNow;

    public DateTimeOffset UpdatedAtUtc { get; set; } = DateTimeOffset.UtcNow;
}
