using LifeVault.Api.Data;
using LifeVault.Api.Modules.Audit;
using Microsoft.EntityFrameworkCore;

namespace LifeVault.Api.Modules.Emergency;

public sealed class EmergencyContactService(
    ApplicationDbContext dbContext,
    IAuditLog auditLog) : IEmergencyContactService
{
    public async Task<IReadOnlyList<EmergencyContactResponse>> GetOwnAsync(
        string ownerSubject,
        CancellationToken cancellationToken)
    {
        var contacts = await dbContext.EmergencyContacts
            .AsNoTracking()
            .Where(item => item.OwnerSubject == ownerSubject)
            .OrderBy(item => item.DisplayName)
            .ToListAsync(cancellationToken);
        return contacts.Select(ToResponse).ToArray();
    }

    public async Task<EmergencyContactResponse?> GetByIdAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken)
    {
        var contact = await dbContext.EmergencyContacts
            .AsNoTracking()
            .SingleOrDefaultAsync(
                item => item.OwnerSubject == ownerSubject && item.Id == id,
                cancellationToken);
        return contact is null ? null : ToResponse(contact);
    }

    public async Task<EmergencyContactResponse> CreateAsync(
        string ownerSubject,
        CreateEmergencyContactRequest request,
        CancellationToken cancellationToken)
    {
        var contact = new EmergencyContact
        {
            OwnerSubject = ownerSubject,
            DisplayName = request.DisplayName.Trim(),
            Relationship = request.Relationship.Trim(),
            PhoneNumber = request.PhoneNumber.Trim(),
        };
        dbContext.EmergencyContacts.Add(contact);
        auditLog.AddEvent(
            ownerSubject,
            "emergency-contact.created",
            "emergency-contact",
            contact.Id);
        await dbContext.SaveChangesAsync(cancellationToken);
        return ToResponse(contact);
    }

    public async Task<bool> DeleteAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken)
    {
        var contact = await dbContext.EmergencyContacts.SingleOrDefaultAsync(
            item => item.OwnerSubject == ownerSubject && item.Id == id,
            cancellationToken);
        if (contact is null) return false;

        auditLog.AddEvent(
            ownerSubject,
            "emergency-contact.deleted",
            "emergency-contact",
            contact.Id);
        dbContext.EmergencyContacts.Remove(contact);
        await dbContext.SaveChangesAsync(cancellationToken);
        return true;
    }

    private static EmergencyContactResponse ToResponse(EmergencyContact contact) =>
        new(
            contact.Id,
            contact.DisplayName,
            contact.Relationship,
            contact.PhoneNumber,
            contact.CreatedAtUtc,
            contact.UpdatedAtUtc);
}
