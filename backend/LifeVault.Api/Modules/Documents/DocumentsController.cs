using Asp.Versioning;
using LifeVault.Api.Modules.Identity;
using Microsoft.AspNetCore.Authorization;
using Microsoft.AspNetCore.Mvc;

namespace LifeVault.Api.Modules.Documents;

[ApiController]
[Authorize]
[ApiVersion(1.0)]
[Route("api/v{version:apiVersion}/documents")]
public sealed class DocumentsController(
    IDocumentService documentService,
    ICurrentActor currentActor) : ControllerBase
{
    /// <summary>Lists document metadata owned by the current identity.</summary>
    [HttpGet]
    [ProducesResponseType<IReadOnlyList<DocumentResponse>>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<IReadOnlyList<DocumentResponse>>> GetOwn(
        CancellationToken cancellationToken)
    {
        return Ok(await documentService.GetOwnAsync(
            currentActor.Subject,
            cancellationToken));
    }

    /// <summary>Gets one document metadata record owned by the current identity.</summary>
    [HttpGet("{id:guid}", Name = "GetDocumentById")]
    [ProducesResponseType<DocumentResponse>(StatusCodes.Status200OK)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<DocumentResponse>> GetById(
        Guid id,
        CancellationToken cancellationToken)
    {
        var document = await documentService.GetByIdAsync(
            currentActor.Subject,
            id,
            cancellationToken);
        return document is null ? NotFound() : Ok(document);
    }

    /// <summary>Creates document metadata for the current identity.</summary>
    [HttpPost]
    [ProducesResponseType<DocumentResponse>(StatusCodes.Status201Created)]
    [ProducesResponseType<ValidationProblemDetails>(StatusCodes.Status400BadRequest)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<ActionResult<DocumentResponse>> Create(
        [FromBody] CreateDocumentRequest request,
        CancellationToken cancellationToken)
    {
        var document = await documentService.CreateAsync(
            currentActor.Subject,
            request,
            cancellationToken);
        return CreatedAtAction(
            nameof(GetById),
            new { version = "1", id = document.Id },
            document);
    }

    /// <summary>Deletes document metadata owned by the current identity.</summary>
    [HttpDelete("{id:guid}")]
    [ProducesResponseType(StatusCodes.Status204NoContent)]
    [ProducesResponseType(StatusCodes.Status404NotFound)]
    [ProducesResponseType(StatusCodes.Status401Unauthorized)]
    public async Task<IActionResult> Delete(
        Guid id,
        CancellationToken cancellationToken)
    {
        var deleted = await documentService.DeleteAsync(
            currentActor.Subject,
            id,
            cancellationToken);
        return deleted ? NoContent() : NotFound();
    }
}
