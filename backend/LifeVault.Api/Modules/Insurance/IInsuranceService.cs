namespace LifeVault.Api.Modules.Insurance;

public interface IInsuranceService
{
    Task<IReadOnlyList<InsurancePolicyResponse>> GetOwnAsync(
        string ownerSubject,
        CancellationToken cancellationToken);

    Task<InsurancePolicyResponse?> GetByIdAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken);

    Task<InsurancePolicyResponse> CreateAsync(
        string ownerSubject,
        CreateInsurancePolicyRequest request,
        CancellationToken cancellationToken);

    Task<bool> DeleteAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken);
}
