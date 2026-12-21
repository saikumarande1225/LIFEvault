namespace LifeVault.Api.Modules.Profiles;

public interface IProfileService
{
    Task<ProfileResponse?> GetMeAsync(
        string identitySubject,
        CancellationToken cancellationToken);

    Task<ProfileResponse> UpdateMeAsync(
        string identitySubject,
        UpdateProfileRequest request,
        CancellationToken cancellationToken);
}
