using LifeVault.Api.Data;
using LifeVault.Api.Modules.Audit;
using Microsoft.EntityFrameworkCore;

namespace LifeVault.Api.Modules.Insurance;

public sealed class InsuranceService(
    ApplicationDbContext dbContext,
    IAuditLog auditLog) : IInsuranceService
{
    public async Task<IReadOnlyList<InsurancePolicyResponse>> GetOwnAsync(
        string ownerSubject,
        CancellationToken cancellationToken)
    {
        var policies = await dbContext.InsurancePolicies
            .AsNoTracking()
            .Where(item => item.OwnerSubject == ownerSubject)
            .OrderBy(item => item.RenewsAtUtc)
            .ToListAsync(cancellationToken);
        return policies.Select(ToResponse).ToArray();
    }

    public async Task<InsurancePolicyResponse?> GetByIdAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken)
    {
        var policy = await dbContext.InsurancePolicies.SingleOrDefaultAsync(
            item => item.OwnerSubject == ownerSubject && item.Id == id,
            cancellationToken);
        return policy is null ? null : ToResponse(policy);
    }

    public async Task<InsurancePolicyResponse> CreateAsync(
        string ownerSubject,
        CreateInsurancePolicyRequest request,
        CancellationToken cancellationToken)
    {
        var policy = new InsurancePolicy
        {
            OwnerSubject = ownerSubject,
            PolicyName = request.PolicyName.Trim(),
            ProviderName = request.ProviderName.Trim(),
            PolicyReference = request.PolicyReference?.Trim(),
            RenewsAtUtc = request.RenewsAtUtc,
        };
        dbContext.InsurancePolicies.Add(policy);
        auditLog.AddEvent(ownerSubject, "insurance.created", "insurance", policy.Id);
        await dbContext.SaveChangesAsync(cancellationToken);
        return ToResponse(policy);
    }

    public async Task<bool> DeleteAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken)
    {
        var policy = await dbContext.InsurancePolicies.SingleOrDefaultAsync(
            item => item.OwnerSubject == ownerSubject && item.Id == id,
            cancellationToken);
        if (policy is null) return false;

        auditLog.AddEvent(ownerSubject, "insurance.deleted", "insurance", policy.Id);
        dbContext.InsurancePolicies.Remove(policy);
        await dbContext.SaveChangesAsync(cancellationToken);
        return true;
    }

    private static InsurancePolicyResponse ToResponse(InsurancePolicy policy) =>
        new(
            policy.Id,
            policy.PolicyName,
            policy.ProviderName,
            policy.PolicyReference,
            policy.RenewsAtUtc,
            policy.CreatedAtUtc,
            policy.UpdatedAtUtc);
}
