using LifeVault.Api.Data;

namespace LifeVault.Api.Modules.Audit;

public sealed class AuditLog(ApplicationDbContext dbContext) : IAuditLog
{
    public void AddEvent(
        string actorSubject,
        string action,
        string resourceType,
        Guid resourceId)
    {
        dbContext.AuditEvents.Add(new AuditEvent
        {
            ActorSubject = actorSubject,
            Action = action,
            ResourceType = resourceType,
            ResourceId = resourceId,
        });
    }
}
