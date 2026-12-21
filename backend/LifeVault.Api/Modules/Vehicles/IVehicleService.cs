namespace LifeVault.Api.Modules.Vehicles;

public interface IVehicleService
{
    Task<IReadOnlyList<VehicleResponse>> GetOwnAsync(
        string ownerSubject,
        CancellationToken cancellationToken);

    Task<VehicleResponse?> GetByIdAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken);

    Task<VehicleResponse> CreateAsync(
        string ownerSubject,
        CreateVehicleRequest request,
        CancellationToken cancellationToken);

    Task<bool> DeleteAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken);
}
