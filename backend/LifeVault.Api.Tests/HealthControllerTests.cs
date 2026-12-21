using LifeVault.Api.Controllers;
using LifeVault.Api.Models;
using Microsoft.AspNetCore.Mvc;

namespace LifeVault.Api.Tests;

public sealed class HealthControllerTests
{
    [Fact]
    public void Get_ReturnsOkWithHealthyStatus()
    {
        var result = new HealthController().Get();

        var okResult = Assert.IsType<OkObjectResult>(result.Result);
        var response = Assert.IsType<HealthResponse>(okResult.Value);
        Assert.Equal("ok", response.Status);
    }
}
