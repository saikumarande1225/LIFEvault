using LifeVault.Api.Data;
using Microsoft.EntityFrameworkCore;

namespace LifeVault.Api.Modules.Audit;

public interface IAuditQueryService
{
    Task<IReadOnlyList<AuditEventResponse>> GetOwnEventsAsync(
        string actorSubject,
        int limit,
        CancellationToken cancellationToken);
}

public sealed class AuditQueryService(ApplicationDbContext dbContext)
    : IAuditQueryService
{
    public async Task<IReadOnlyList<AuditEventResponse>> GetOwnEventsAsync(
        string actorSubject,
        int limit,
        CancellationToken cancellationToken)
    {
        return await dbContext.AuditEvents
            .AsNoTracking()
            .Where(item => item.ActorSubject == actorSubject)
            .OrderByDescending(item => item.HappenedAtUtc)
            .Take(limit)
            .Select(item => new AuditEventResponse(
                item.Id,
                item.Action,
                item.ResourceType,
                item.ResourceId,
                item.HappenedAtUtc))
            .ToListAsync(cancellationToken);
    }
}
