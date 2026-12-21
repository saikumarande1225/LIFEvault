using LifeVault.Api.Data;
using LifeVault.Api.Modules.Audit;
using Microsoft.EntityFrameworkCore;

namespace LifeVault.Api.Modules.Vehicles;

public sealed class VehicleService(
    ApplicationDbContext dbContext,
    IAuditLog auditLog) : IVehicleService
{
    public async Task<IReadOnlyList<VehicleResponse>> GetOwnAsync(
        string ownerSubject,
        CancellationToken cancellationToken)
    {
        var vehicles = await dbContext.Vehicles
            .AsNoTracking()
            .Where(item => item.OwnerSubject == ownerSubject)
            .OrderBy(item => item.Name)
            .ToListAsync(cancellationToken);
        return vehicles.Select(ToResponse).ToArray();
    }

    public async Task<VehicleResponse?> GetByIdAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken)
    {
        var vehicle = await dbContext.Vehicles.SingleOrDefaultAsync(
            item => item.OwnerSubject == ownerSubject && item.Id == id,
            cancellationToken);
        return vehicle is null ? null : ToResponse(vehicle);
    }

    public async Task<VehicleResponse> CreateAsync(
        string ownerSubject,
        CreateVehicleRequest request,
        CancellationToken cancellationToken)
    {
        var vehicle = new VehicleRecord
        {
            OwnerSubject = ownerSubject,
            Name = request.Name.Trim(),
            Make = request.Make.Trim(),
            Model = request.Model.Trim(),
            Year = request.Year,
            RegistrationNumber = request.RegistrationNumber?.Trim(),
        };
        dbContext.Vehicles.Add(vehicle);
        auditLog.AddEvent(ownerSubject, "vehicle.created", "vehicle", vehicle.Id);
        await dbContext.SaveChangesAsync(cancellationToken);
        return ToResponse(vehicle);
    }

    public async Task<bool> DeleteAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken)
    {
        var vehicle = await dbContext.Vehicles.SingleOrDefaultAsync(
            item => item.OwnerSubject == ownerSubject && item.Id == id,
            cancellationToken);
        if (vehicle is null) return false;

        auditLog.AddEvent(ownerSubject, "vehicle.deleted", "vehicle", vehicle.Id);
        dbContext.Vehicles.Remove(vehicle);
        await dbContext.SaveChangesAsync(cancellationToken);
        return true;
    }

    private static VehicleResponse ToResponse(VehicleRecord vehicle) =>
        new(
            vehicle.Id,
            vehicle.Name,
            vehicle.Make,
            vehicle.Model,
            vehicle.Year,
            vehicle.RegistrationNumber,
            vehicle.CreatedAtUtc,
            vehicle.UpdatedAtUtc);
}
