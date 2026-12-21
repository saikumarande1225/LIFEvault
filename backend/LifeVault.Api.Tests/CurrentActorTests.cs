using System.Security.Claims;
using LifeVault.Api.Modules.Identity;
using Microsoft.AspNetCore.Http;

namespace LifeVault.Api.Tests;

public sealed class CurrentActorTests
{
    [Fact]
    public void Subject_UsesAuthenticatedSubjectClaim()
    {
        var context = new DefaultHttpContext
        {
            User = new ClaimsPrincipal(
                new ClaimsIdentity(
                    [new Claim("sub", "provider-subject")],
                    authenticationType: "test")),
        };
        var actor = new CurrentActor(new HttpContextAccessor { HttpContext = context });

        Assert.Equal("provider-subject", actor.Subject);
    }

    [Fact]
    public void Subject_RejectsMissingSubjectClaim()
    {
        var context = new DefaultHttpContext
        {
            User = new ClaimsPrincipal(new ClaimsIdentity()),
        };
        var actor = new CurrentActor(new HttpContextAccessor { HttpContext = context });

        Assert.Throws<UnauthorizedAccessException>(() => actor.Subject);
    }
}
