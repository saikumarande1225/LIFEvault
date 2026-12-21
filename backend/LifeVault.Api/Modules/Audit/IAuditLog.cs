namespace LifeVault.Api.Modules.Audit;

public interface IAuditLog
{
    void AddEvent(
        string actorSubject,
        string action,
        string resourceType,
        Guid resourceId);
}
