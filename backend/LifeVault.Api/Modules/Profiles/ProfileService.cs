using LifeVault.Api.Data;
using LifeVault.Api.Modules.Audit;
using Microsoft.EntityFrameworkCore;

namespace LifeVault.Api.Modules.Profiles;

public sealed class ProfileService(
    ApplicationDbContext dbContext,
    IAuditLog auditLog) : IProfileService
{
    public async Task<ProfileResponse?> GetMeAsync(
        string identitySubject,
        CancellationToken cancellationToken)
    {
        return await dbContext.UserProfiles
            .AsNoTracking()
            .Where(profile => profile.IdentitySubject == identitySubject)
            .Select(profile => new ProfileResponse(
                profile.Id,
                profile.DisplayName,
                profile.EmailAddress,
                profile.CreatedAtUtc,
                profile.UpdatedAtUtc))
            .SingleOrDefaultAsync(cancellationToken);
    }

    public async Task<ProfileResponse> UpdateMeAsync(
        string identitySubject,
        UpdateProfileRequest request,
        CancellationToken cancellationToken)
    {
        var profile = await dbContext.UserProfiles
            .SingleOrDefaultAsync(
                item => item.IdentitySubject == identitySubject,
                cancellationToken);
        var action = profile is null ? "profile.created" : "profile.updated";

        if (profile is null)
        {
            profile = new UserProfile
            {
                IdentitySubject = identitySubject,
                DisplayName = request.DisplayName.Trim(),
                EmailAddress = request.EmailAddress?.Trim(),
            };
            dbContext.UserProfiles.Add(profile);
        }
        else
        {
            profile.DisplayName = request.DisplayName.Trim();
            profile.EmailAddress = request.EmailAddress?.Trim();
            profile.UpdatedAtUtc = DateTimeOffset.UtcNow;
        }

        auditLog.AddEvent(identitySubject, action, "profile", profile.Id);
        await dbContext.SaveChangesAsync(cancellationToken);

        return new ProfileResponse(
            profile.Id,
            profile.DisplayName,
            profile.EmailAddress,
            profile.CreatedAtUtc,
            profile.UpdatedAtUtc);
    }
}
