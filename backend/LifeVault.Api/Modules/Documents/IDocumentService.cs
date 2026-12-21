namespace LifeVault.Api.Modules.Documents;

public interface IDocumentService
{
    Task<IReadOnlyList<DocumentResponse>> GetOwnAsync(
        string ownerSubject,
        CancellationToken cancellationToken);

    Task<DocumentResponse?> GetByIdAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken);

    Task<DocumentResponse> CreateAsync(
        string ownerSubject,
        CreateDocumentRequest request,
        CancellationToken cancellationToken);

    Task<bool> DeleteAsync(
        string ownerSubject,
        Guid id,
        CancellationToken cancellationToken);
}
