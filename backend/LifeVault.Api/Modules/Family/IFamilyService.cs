namespace LifeVault.Api.Modules.Family;

public interface IFamilyService
{
    Task<IReadOnlyList<FamilyMemberResponse>> GetOwnAsync(
        string ownerSubject,
        CancellationToken cancellationToken);

    Task<FamilyMemberResponse?> GetByIdAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken);

    Task<FamilyMemberResponse> CreateAsync(
        string ownerSubject,
        CreateFamilyMemberRequest request,
        CancellationToken cancellationToken);

    Task<bool> DeleteAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken);
}
