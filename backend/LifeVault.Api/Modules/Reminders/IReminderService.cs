namespace LifeVault.Api.Modules.Reminders;

public interface IReminderService
{
    Task<IReadOnlyList<ReminderResponse>> GetOwnAsync(
        string ownerSubject,
        CancellationToken cancellationToken);

    Task<ReminderResponse?> GetByIdAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken);

    Task<ReminderResponse> CreateAsync(
        string ownerSubject,
        CreateReminderRequest request,
        CancellationToken cancellationToken);

    Task<bool> DeleteAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken);
}
