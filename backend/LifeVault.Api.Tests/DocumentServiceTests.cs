using LifeVault.Api.Data;
using LifeVault.Api.Modules.Audit;
using LifeVault.Api.Modules.Documents;
using Microsoft.EntityFrameworkCore;

namespace LifeVault.Api.Tests;

public sealed class DocumentServiceTests
{
    [Fact]
    public async Task DocumentOperations_AreRestrictedToTheOwningIdentityAndAudited()
    {
        var options = new DbContextOptionsBuilder<ApplicationDbContext>()
            .UseInMemoryDatabase(Guid.NewGuid().ToString())
            .Options;
        await using var dbContext = new ApplicationDbContext(options);
        var service = new DocumentService(dbContext, new AuditLog(dbContext));

        var aliceDocument = await service.CreateAsync(
            "identity-alice",
            new CreateDocumentRequest
            {
                Name = "Passport",
                Category = DocumentCategory.Identity,
            },
            CancellationToken.None);
        await service.CreateAsync(
            "identity-bob",
            new CreateDocumentRequest
            {
                Name = "Policy",
                Category = DocumentCategory.Insurance,
            },
            CancellationToken.None);

        var aliceDocuments = await service.GetOwnAsync(
            "identity-alice",
            CancellationToken.None);
        var bobAttempt = await service.GetByIdAsync(
            "identity-bob",
            aliceDocument.Id,
            CancellationToken.None);
        var bobDeleteAttempt = await service.DeleteAsync(
            "identity-bob",
            aliceDocument.Id,
            CancellationToken.None);

        Assert.Single(aliceDocuments);
        Assert.Equal("Passport", aliceDocuments[0].Name);
        Assert.Null(bobAttempt);
        Assert.False(bobDeleteAttempt);
        Assert.Equal(2, await dbContext.AuditEvents.CountAsync());
    }
}
