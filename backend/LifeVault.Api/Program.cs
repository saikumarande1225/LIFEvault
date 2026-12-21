using Asp.Versioning;
using Asp.Versioning.OpenApi;
using LifeVault.Api.Data;
using LifeVault.Api.Middleware;
using LifeVault.Api.Modules.Audit;
using LifeVault.Api.Modules.Documents;
using LifeVault.Api.Modules.Emergency;
using LifeVault.Api.Modules.Family;
using LifeVault.Api.Modules.Identity;
using LifeVault.Api.Modules.Insurance;
using LifeVault.Api.Modules.Profiles;
using LifeVault.Api.Modules.Reminders;
using LifeVault.Api.Modules.Vehicles;
using Microsoft.AspNetCore.Authentication.JwtBearer;
using Microsoft.EntityFrameworkCore;
using Microsoft.IdentityModel.Tokens;

var builder = WebApplication.CreateBuilder(args);
builder.Logging.AddJsonConsole();

var connectionString = builder.Configuration.GetConnectionString("LifeVault");
var hasDatabaseConnection = !string.IsNullOrWhiteSpace(connectionString);
if (!hasDatabaseConnection && !builder.Environment.IsDevelopment())
{
    throw new InvalidOperationException(
        "Configure ConnectionStrings:LifeVault before starting the API.");
}

var authority = builder.Configuration["Authentication:Authority"];
var audience = builder.Configuration["Authentication:Audience"];
if (!builder.Environment.IsDevelopment() &&
    (string.IsNullOrWhiteSpace(authority) || string.IsNullOrWhiteSpace(audience)))
{
    throw new InvalidOperationException(
        "Configure Authentication:Authority and Authentication:Audience before starting outside Development.");
}

builder.Services.AddControllers()
    .AddJsonOptions(options =>
        options.JsonSerializerOptions.Converters.Add(
            new System.Text.Json.Serialization.JsonStringEnumConverter()));
builder.Services.AddProblemDetails(options =>
{
    options.CustomizeProblemDetails = context =>
        context.ProblemDetails.Extensions["traceId"] =
            context.HttpContext.TraceIdentifier;
});
builder.Services.AddExceptionHandler<ApiExceptionHandler>();
builder.Services.AddHttpContextAccessor();
builder.Services.AddDbContext<ApplicationDbContext>(options =>
{
    if (hasDatabaseConnection)
    {
        options.UseNpgsql(connectionString);
    }
});

builder.Services
    .AddApiVersioning(options =>
    {
        options.DefaultApiVersion = new ApiVersion(1, 0);
        options.AssumeDefaultVersionWhenUnspecified = false;
        options.ReportApiVersions = true;
        options.ApiVersionReader = new UrlSegmentApiVersionReader();
    })
    .AddMvc()
    .AddApiExplorer(options =>
    {
        options.GroupNameFormat = "'v'VVV";
        options.SubstituteApiVersionInUrl = true;
    })
    .AddOpenApi();

builder.Services
    .AddAuthentication(JwtBearerDefaults.AuthenticationScheme)
    .AddJwtBearer(options =>
    {
        options.Authority = authority;
        options.Audience = audience;
        options.RequireHttpsMetadata = true;
        options.MapInboundClaims = false;
        options.TokenValidationParameters = new TokenValidationParameters
        {
            ValidateIssuer = true,
            ValidateAudience = true,
            ValidateLifetime = true,
            ValidateIssuerSigningKey = true,
            NameClaimType = "name",
            RoleClaimType = "roles",
            ClockSkew = TimeSpan.FromMinutes(1),
        };
    });
builder.Services.AddAuthorization();

builder.Services.AddScoped<ICurrentActor, CurrentActor>();
builder.Services.AddScoped<IAuditLog, AuditLog>();
builder.Services.AddScoped<IAuditQueryService, AuditQueryService>();
builder.Services.AddScoped<IProfileService, ProfileService>();
builder.Services.AddScoped<IDocumentService, DocumentService>();
builder.Services.AddScoped<IInsuranceService, InsuranceService>();
builder.Services.AddScoped<IVehicleService, VehicleService>();
builder.Services.AddScoped<IFamilyService, FamilyService>();
builder.Services.AddScoped<IReminderService, ReminderService>();
builder.Services.AddScoped<IEmergencyContactService, EmergencyContactService>();

var app = builder.Build();

if (!hasDatabaseConnection)
{
    app.Logger.LogWarning(
        "PostgreSQL is not configured. Data endpoints will not be available.");
}

app.UseExceptionHandler();
app.UseStatusCodePages();
app.UseMiddleware<RequestLoggingMiddleware>();
app.UseHttpsRedirection();
app.UseAuthentication();
app.UseAuthorization();

if (app.Environment.IsDevelopment())
{
    app.MapOpenApi().WithDocumentPerVersion();
}

app.MapControllers();
app.Run();

public partial class Program { }
