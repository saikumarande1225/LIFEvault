using LifeVault.Api.Modules.Audit;
using LifeVault.Api.Modules.Documents;
using LifeVault.Api.Modules.Emergency;
using LifeVault.Api.Modules.Family;
using LifeVault.Api.Modules.Insurance;
using LifeVault.Api.Modules.Profiles;
using LifeVault.Api.Modules.Reminders;
using LifeVault.Api.Modules.Vehicles;
using Microsoft.EntityFrameworkCore;

namespace LifeVault.Api.Data;

public sealed class ApplicationDbContext(
    DbContextOptions<ApplicationDbContext> options) : DbContext(options)
{
    public DbSet<UserProfile> UserProfiles => Set<UserProfile>();

    public DbSet<DocumentRecord> Documents => Set<DocumentRecord>();

    public DbSet<InsurancePolicy> InsurancePolicies => Set<InsurancePolicy>();

    public DbSet<VehicleRecord> Vehicles => Set<VehicleRecord>();

    public DbSet<FamilyMember> FamilyMembers => Set<FamilyMember>();

    public DbSet<ReminderRecord> Reminders => Set<ReminderRecord>();

    public DbSet<EmergencyContact> EmergencyContacts => Set<EmergencyContact>();

    public DbSet<AuditEvent> AuditEvents => Set<AuditEvent>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<UserProfile>(entity =>
        {
            entity.HasKey(profile => profile.Id);
            entity.HasIndex(profile => profile.IdentitySubject).IsUnique();
            entity.Property(profile => profile.IdentitySubject).HasMaxLength(200);
            entity.Property(profile => profile.DisplayName).HasMaxLength(160);
            entity.Property(profile => profile.EmailAddress).HasMaxLength(320);
        });

        modelBuilder.Entity<DocumentRecord>(entity =>
        {
            entity.HasKey(document => document.Id);
            entity.HasIndex(document => new { document.OwnerSubject, document.CreatedAtUtc });
            entity.Property(document => document.OwnerSubject).HasMaxLength(200);
            entity.Property(document => document.Name).HasMaxLength(200);
            entity.Property(document => document.Category).HasMaxLength(40);
        });

        modelBuilder.Entity<InsurancePolicy>(entity =>
        {
            entity.HasKey(policy => policy.Id);
            entity.HasIndex(policy => new { policy.OwnerSubject, policy.RenewsAtUtc });
            entity.Property(policy => policy.OwnerSubject).HasMaxLength(200);
            entity.Property(policy => policy.PolicyName).HasMaxLength(160);
            entity.Property(policy => policy.ProviderName).HasMaxLength(160);
            entity.Property(policy => policy.PolicyReference).HasMaxLength(120);
        });

        modelBuilder.Entity<VehicleRecord>(entity =>
        {
            entity.HasKey(vehicle => vehicle.Id);
            entity.HasIndex(vehicle => vehicle.OwnerSubject);
            entity.Property(vehicle => vehicle.OwnerSubject).HasMaxLength(200);
            entity.Property(vehicle => vehicle.Name).HasMaxLength(120);
            entity.Property(vehicle => vehicle.Make).HasMaxLength(100);
            entity.Property(vehicle => vehicle.Model).HasMaxLength(100);
            entity.Property(vehicle => vehicle.RegistrationNumber).HasMaxLength(40);
        });

        modelBuilder.Entity<FamilyMember>(entity =>
        {
            entity.HasKey(member => member.Id);
            entity.HasIndex(member => new { member.OwnerSubject, member.CreatedAtUtc });
            entity.Property(member => member.OwnerSubject).HasMaxLength(200);
            entity.Property(member => member.DisplayName).HasMaxLength(160);
            entity.Property(member => member.Relationship).HasMaxLength(80);
            entity.Property(member => member.EmailAddress).HasMaxLength(320);
        });

        modelBuilder.Entity<ReminderRecord>(entity =>
        {
            entity.HasKey(reminder => reminder.Id);
            entity.HasIndex(reminder => new { reminder.OwnerSubject, reminder.DueAtUtc });
            entity.Property(reminder => reminder.OwnerSubject).HasMaxLength(200);
            entity.Property(reminder => reminder.Title).HasMaxLength(200);
        });

        modelBuilder.Entity<EmergencyContact>(entity =>
        {
            entity.HasKey(contact => contact.Id);
            entity.HasIndex(contact => contact.OwnerSubject);
            entity.Property(contact => contact.OwnerSubject).HasMaxLength(200);
            entity.Property(contact => contact.DisplayName).HasMaxLength(160);
            entity.Property(contact => contact.Relationship).HasMaxLength(80);
            entity.Property(contact => contact.PhoneNumber).HasMaxLength(40);
        });

        modelBuilder.Entity<AuditEvent>(entity =>
        {
            entity.HasKey(auditEvent => auditEvent.Id);
            entity.HasIndex(auditEvent => new
            {
                auditEvent.ActorSubject,
                auditEvent.HappenedAtUtc
            });
            entity.Property(auditEvent => auditEvent.ActorSubject).HasMaxLength(200);
            entity.Property(auditEvent => auditEvent.Action).HasMaxLength(80);
            entity.Property(auditEvent => auditEvent.ResourceType).HasMaxLength(80);
        });
    }
}
