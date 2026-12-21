namespace LifeVault.Api.Modules.Emergency;

public interface IEmergencyContactService
{
    Task<IReadOnlyList<EmergencyContactResponse>> GetOwnAsync(
        string ownerSubject,
        CancellationToken cancellationToken);

    Task<EmergencyContactResponse?> GetByIdAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken);

    Task<EmergencyContactResponse> CreateAsync(
        string ownerSubject,
        CreateEmergencyContactRequest request,
        CancellationToken cancellationToken);

    Task<bool> DeleteAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken);
}
