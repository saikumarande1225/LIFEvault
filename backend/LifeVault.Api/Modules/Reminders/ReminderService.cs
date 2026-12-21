using LifeVault.Api.Data;
using LifeVault.Api.Modules.Audit;
using Microsoft.EntityFrameworkCore;

namespace LifeVault.Api.Modules.Reminders;

public sealed class ReminderService(
    ApplicationDbContext dbContext,
    IAuditLog auditLog) : IReminderService
{
    public async Task<IReadOnlyList<ReminderResponse>> GetOwnAsync(
        string ownerSubject,
        CancellationToken cancellationToken)
    {
        var reminders = await dbContext.Reminders
            .AsNoTracking()
            .Where(item => item.OwnerSubject == ownerSubject)
            .OrderBy(item => item.DueAtUtc)
            .ToListAsync(cancellationToken);
        return reminders.Select(ToResponse).ToArray();
    }

    public async Task<ReminderResponse?> GetByIdAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken)
    {
        var reminder = await dbContext.Reminders
            .AsNoTracking()
            .SingleOrDefaultAsync(
                item => item.OwnerSubject == ownerSubject && item.Id == id,
                cancellationToken);
        return reminder is null ? null : ToResponse(reminder);
    }

    public async Task<ReminderResponse> CreateAsync(
        string ownerSubject,
        CreateReminderRequest request,
        CancellationToken cancellationToken)
    {
        var reminder = new ReminderRecord
        {
            OwnerSubject = ownerSubject,
            Title = request.Title.Trim(),
            DueAtUtc = request.DueAtUtc,
        };
        dbContext.Reminders.Add(reminder);
        auditLog.AddEvent(ownerSubject, "reminder.created", "reminder", reminder.Id);
        await dbContext.SaveChangesAsync(cancellationToken);
        return ToResponse(reminder);
    }

    public async Task<bool> DeleteAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken)
    {
        var reminder = await dbContext.Reminders.SingleOrDefaultAsync(
            item => item.OwnerSubject == ownerSubject && item.Id == id,
            cancellationToken);
        if (reminder is null) return false;

        auditLog.AddEvent(ownerSubject, "reminder.deleted", "reminder", reminder.Id);
        dbContext.Reminders.Remove(reminder);
        await dbContext.SaveChangesAsync(cancellationToken);
        return true;
    }

    private static ReminderResponse ToResponse(ReminderRecord reminder) =>
        new(
            reminder.Id,
            reminder.Title,
            reminder.DueAtUtc,
            reminder.IsEnabled,
            reminder.CreatedAtUtc,
            reminder.UpdatedAtUtc);
}
