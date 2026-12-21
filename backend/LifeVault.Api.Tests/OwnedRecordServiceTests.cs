using LifeVault.Api.Data;
using LifeVault.Api.Modules.Audit;
using LifeVault.Api.Modules.Emergency;
using LifeVault.Api.Modules.Family;
using LifeVault.Api.Modules.Reminders;
using Microsoft.EntityFrameworkCore;

namespace LifeVault.Api.Tests;

public sealed class OwnedRecordServiceTests
{
    [Fact]
    public async Task FamilyReminderAndEmergencyRecords_AreHiddenFromOtherIdentities()
    {
        var options = new DbContextOptionsBuilder<ApplicationDbContext>()
            .UseInMemoryDatabase(Guid.NewGuid().ToString())
            .Options;
        await using var dbContext = new ApplicationDbContext(options);
        var auditLog = new AuditLog(dbContext);
        var familyService = new FamilyService(dbContext, auditLog);
        var reminderService = new ReminderService(dbContext, auditLog);
        var emergencyContactService = new EmergencyContactService(dbContext, auditLog);
        var cancellationToken = CancellationToken.None;

        var familyMember = await familyService.CreateAsync(
            "identity-alice",
            new CreateFamilyMemberRequest
            {
                DisplayName = "Alex",
                Relationship = "Sibling",
            },
            cancellationToken);
        var reminder = await reminderService.CreateAsync(
            "identity-alice",
            new CreateReminderRequest
            {
                Title = "Renew policy",
                DueAtUtc = DateTimeOffset.UtcNow.AddDays(10),
            },
            cancellationToken);
        var emergencyContact = await emergencyContactService.CreateAsync(
            "identity-alice",
            new CreateEmergencyContactRequest
            {
                DisplayName = "Sam",
                Relationship = "Friend",
                PhoneNumber = "+15555550123",
            },
            cancellationToken);

        Assert.Null(await familyService.GetByIdAsync(
            "identity-bob",
            familyMember.Id,
            cancellationToken));
        Assert.Null(await reminderService.GetByIdAsync(
            "identity-bob",
            reminder.Id,
            cancellationToken));
        Assert.Null(await emergencyContactService.GetByIdAsync(
            "identity-bob",
            emergencyContact.Id,
            cancellationToken));
    }
}
