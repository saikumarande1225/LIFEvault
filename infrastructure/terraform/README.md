# LIFEVault Azure infrastructure

This Terraform root defines the same modular-monolith infrastructure for
development, test, and production. Environment-specific values are kept in
`environments/*.tfvars`; each environment must use a separate Terraform
workspace and a separate protected state key.

The initial review target is **development in Central India**. Central India
(Pune) is a reasonable starting point for India-focused latency. A single
region cannot provide low latency worldwide. Global delivery would require a
reviewed edge layer and additional regional API deployments; database
replication and data-residency requirements must be decided before adding
those.

## Resources in scope

- Dedicated resource group and VNet per environment.
- Linux App Service hosting the .NET 10 API, with a system-assigned identity,
  HTTPS-only access, health check, and VNet integration.
- Azure Database for PostgreSQL Flexible Server using private delegated
  networking and Microsoft Entra authentication (password authentication
  disabled).
- Private Blob Storage with public access and shared-key authorization
  disabled, private endpoint, identity-scoped blob access, versioning, and
  soft-delete recovery.
- Private Key Vault with purge protection, soft delete, an RSA wrapping key,
  and only the API identity's crypto role.
- Log Analytics, workspace-based Application Insights, and diagnostic
  settings for the API, database, storage, and vault.
- PostgreSQL point-in-time recovery retention; production sizing, zone
  redundancy, and retention are separate environment variables.

The API is public over HTTPS so the Flutter clients can reach it. PostgreSQL,
Blob Storage, and Key Vault are private. The application currently does not
implement Azure managed-identity PostgreSQL token authentication or Blob /
Key Vault provider adapters; the infrastructure does not pretend those API
integrations are operational. The health endpoint can be hosted, but
database-backed routes and document operations require those code
integrations and database role bootstrap before deployment.
The API currently also requires `ConnectionStrings__LifeVault` at startup
outside Development; this Terraform intentionally creates no database
password. Test and production hosting must wait for the API's secretless
managed-identity PostgreSQL connection support.

## Prerequisites

- Terraform CLI compatible with the constraint in `terraform.tf`.
- Azure CLI authenticated to the intended subscription (`az login` and
  `az account set --subscription ...`), with rights to create the resources
  and role assignments in the subscription.
- A unique lowercase alphanumeric `name_suffix` for Azure global resource
  names.
- Subscription-level registration of the `Microsoft.Network`,
  `Microsoft.DBforPostgreSQL`, `Microsoft.Storage`, `Microsoft.KeyVault`,
  `Microsoft.Web`, `Microsoft.Insights`, `Microsoft.OperationalInsights`, and
  `Microsoft.Authorization` resource providers. Provider registration is
  disabled in Terraform to avoid requiring broad subscription permissions.
- An Azure CLI/managed identity with access to the selected subscription and
  network access to the private Key Vault when Terraform creates the wrapping
  key. A self-hosted runner inside the VNet is needed for that operation
  after the private endpoints are established.
- An approved OIDC authority and API audience for protected API hosting.
- For PostgreSQL operations, the object ID and display name of the approved
  Microsoft Entra administrator. Do not use a personal identity for
  production; use a controlled operator group or identity.
- Before applying: protected remote Terraform state with encryption, soft
  delete, versioning, restricted access, and a distinct state key per
  environment. The backend storage is intentionally not provisioned by this
  stack.

No passwords, client secrets, SAS tokens, or signing keys are Terraform
inputs. Use Azure CLI authentication for planning, and workload identity for
CI. Do not commit `*.tfstate`, `*.tfplan`, `.terraform/`, or environment
overrides containing sensitive data.

## Plan development only

From this directory, first create/approve the protected state account and
container out-of-band. Use Azure AD authorization for state access; never
enable shared-key state access or put credentials in the backend config.
Initialize with a unique key and select the `dev` workspace:

```sh
terraform init \
  -backend-config="resource_group_name=<state-resource-group>" \
  -backend-config="storage_account_name=<state-storage-account>" \
  -backend-config="container_name=<state-container>" \
  -backend-config="key=lifevault/terraform.tfstate" \
  -backend-config="use_azuread_auth=true"
terraform workspace select dev 2>/dev/null || terraform workspace new dev
terraform plan \
  -var-file=environments/dev.tfvars \
  -var="name_suffix=replace-with-unique-suffix" \
  -var="oidc_authority=https://your-tenant.example/" \
  -var="oidc_audience=api://your-api-id" \
  -out=dev.tfplan
terraform show dev.tfplan
```

Set `ARM_SUBSCRIPTION_ID` or pass `subscription_id` through an untracked
environment variable. Do not put credentials in the command line or a
committed file. The Terraform executor must also have network access to the
private Key Vault for key creation. A plan must be reviewed again after any
re-plan.

To review test or production, use the matching workspace and var-file, a
separate remote-state key, and a separately generated plan. Production
defaults are intentionally higher availability/cost. Never reuse a
development plan for another environment.

## Validation and deployment

```sh
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
```

Plan requires Azure authentication, a valid subscription, and the protected
remote backend. This repository does not run `terraform apply` automatically.
After an approved apply, deploy
the API artifact separately through a protected CI workflow and configure
PostgreSQL database roles for the API identity using Microsoft Entra
authentication. Apply the checked-in EF Core migrations through a controlled
deployment step; the application does not mutate schema at startup.

## Backup, restore, and monitoring

PostgreSQL uses Azure-managed backups and point-in-time recovery for the
configured retention window. Geo-redundant backups are off by default until
data residency and paired-region storage are explicitly approved. Production
uses zone-redundant database HA in a supported region. Blob versioning and
soft delete provide recovery for accidental modification/deletion; these
controls are not a substitute for a tested export/restore process. Key Vault
soft delete and purge protection protect recoverability of key objects.

Diagnostic settings send resource logs and platform metrics to the
environment's Log Analytics workspace. Application Insights is workspace
based. Never add document contents, access tokens, or credentials to
application logs. Define and test alert thresholds, retention, restore
procedures, and recovery objectives before production.

## Cost and design notes

Private endpoints, Log Analytics ingestion/retention, PostgreSQL, App Service
plans, and production HA are billable. Review the generated plan and current
Azure prices for the selected region and SKUs before applying. This stack
does not include Front Door, a CDN, public DNS/custom domains, a WAF, identity
provider resources, OCR, notification providers, or a cross-region active
deployment.
