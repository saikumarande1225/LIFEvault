using Asp.Versioning;
using LifeVault.Api.Models;
using Microsoft.AspNetCore.Mvc;

namespace LifeVault.Api.Controllers;

[ApiController]
[ApiVersionNeutral]
[Route("api/health")]
public sealed class HealthController : ControllerBase
{
    [HttpGet]
    [ProducesResponseType<HealthResponse>(StatusCodes.Status200OK)]
    public ActionResult<HealthResponse> Get()
    {
        return Ok(new HealthResponse("ok"));
    }
}
