using LifeVault.Api.Data;
using LifeVault.Api.Modules.Audit;
using Microsoft.EntityFrameworkCore;

namespace LifeVault.Api.Modules.Family;

public sealed class FamilyService(
    ApplicationDbContext dbContext,
    IAuditLog auditLog) : IFamilyService
{
    public async Task<IReadOnlyList<FamilyMemberResponse>> GetOwnAsync(
        string ownerSubject,
        CancellationToken cancellationToken)
    {
        var members = await dbContext.FamilyMembers
            .AsNoTracking()
            .Where(item => item.OwnerSubject == ownerSubject)
            .OrderBy(item => item.DisplayName)
            .ToListAsync(cancellationToken);
        return members.Select(ToResponse).ToArray();
    }

    public async Task<FamilyMemberResponse?> GetByIdAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken)
    {
        var member = await dbContext.FamilyMembers
            .AsNoTracking()
            .SingleOrDefaultAsync(
                item => item.OwnerSubject == ownerSubject && item.Id == id,
                cancellationToken);
        return member is null ? null : ToResponse(member);
    }

    public async Task<FamilyMemberResponse> CreateAsync(
        string ownerSubject,
        CreateFamilyMemberRequest request,
        CancellationToken cancellationToken)
    {
        var member = new FamilyMember
        {
            OwnerSubject = ownerSubject,
            DisplayName = request.DisplayName.Trim(),
            Relationship = request.Relationship.Trim(),
            EmailAddress = request.EmailAddress?.Trim(),
        };
        dbContext.FamilyMembers.Add(member);
        auditLog.AddEvent(ownerSubject, "family-member.created", "family-member", member.Id);
        await dbContext.SaveChangesAsync(cancellationToken);
        return ToResponse(member);
    }

    public async Task<bool> DeleteAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken)
    {
        var member = await dbContext.FamilyMembers.SingleOrDefaultAsync(
            item => item.OwnerSubject == ownerSubject && item.Id == id,
            cancellationToken);
        if (member is null) return false;

        auditLog.AddEvent(ownerSubject, "family-member.deleted", "family-member", member.Id);
        dbContext.FamilyMembers.Remove(member);
        await dbContext.SaveChangesAsync(cancellationToken);
        return true;
    }

    private static FamilyMemberResponse ToResponse(FamilyMember member) =>
        new(
            member.Id,
            member.DisplayName,
            member.Relationship,
            member.EmailAddress,
            member.CreatedAtUtc,
            member.UpdatedAtUtc);
}
