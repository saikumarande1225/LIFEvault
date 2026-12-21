using LifeVault.Api.Data;
using LifeVault.Api.Modules.Audit;
using Microsoft.EntityFrameworkCore;

namespace LifeVault.Api.Modules.Documents;

public sealed class DocumentService(
    ApplicationDbContext dbContext,
    IAuditLog auditLog) : IDocumentService
{
    public async Task<IReadOnlyList<DocumentResponse>> GetOwnAsync(
        string ownerSubject,
        CancellationToken cancellationToken)
    {
        var documents = await dbContext.Documents
            .AsNoTracking()
            .Where(document => document.OwnerSubject == ownerSubject)
            .OrderByDescending(document => document.UpdatedAtUtc)
            .ToListAsync(cancellationToken);
        return documents.Select(ToResponse).ToArray();
    }

    public async Task<DocumentResponse?> GetByIdAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken)
    {
        var document = await dbContext.Documents
            .AsNoTracking()
            .Where(document =>
                document.OwnerSubject == ownerSubject && document.Id == id)
            .SingleOrDefaultAsync(cancellationToken);
        return document is null ? null : ToResponse(document);
    }

    public async Task<DocumentResponse> CreateAsync(
        string ownerSubject,
        CreateDocumentRequest request,
        CancellationToken cancellationToken)
    {
        var document = new DocumentRecord
        {
            OwnerSubject = ownerSubject,
            Name = request.Name.Trim(),
            Category = request.Category.ToString(),
        };
        dbContext.Documents.Add(document);
        auditLog.AddEvent(ownerSubject, "document.created", "document", document.Id);
        await dbContext.SaveChangesAsync(cancellationToken);
        return ToResponse(document);
    }

    public async Task<bool> DeleteAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken)
    {
        var document = await dbContext.Documents.SingleOrDefaultAsync(
            item => item.OwnerSubject == ownerSubject && item.Id == id,
            cancellationToken);
        if (document is null) return false;

        auditLog.AddEvent(ownerSubject, "document.deleted", "document", document.Id);
        dbContext.Documents.Remove(document);
        await dbContext.SaveChangesAsync(cancellationToken);
        return true;
    }

    private static DocumentResponse ToResponse(DocumentRecord document) =>
        new(
            document.Id,
            document.Name,
            Enum.Parse<DocumentCategory>(document.Category),
            document.CreatedAtUtc,
            document.UpdatedAtUtc);
}
