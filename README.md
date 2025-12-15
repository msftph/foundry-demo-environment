# Foundry Demo Environment (Terraform)

This repo provisions an **Azure AI Foundry (Classic)** environment using Terraform + `azapi`.

## What it deploys

- Resource group
- Azure AI Foundry (Classic) / AI Services account (`Microsoft.CognitiveServices/accounts`, kind `AIServices`)
- An AI Foundry project (`Microsoft.CognitiveServices/accounts/projects`)
- A model deployment under the Foundry account (OpenAI model deployment)
- A **SharePoint Online List connection** under the Foundry project (used as a Classic “knowledge store” / knowledge source)

## Prerequisites

- Terraform installed (this repo was validated with Terraform 1.14+)
- An Azure subscription you can deploy into
- Authentication for Terraform to Azure (pick one):
  - `az login` in the same shell session, or
  - other supported Azure auth methods for the `azapi` provider

## Required inputs

This repo uses Terraform variables. Provide them via `-var`, a `*.tfvars` file, or environment variables.

### Core

- `location` – Azure region (e.g., `eastus`)
- `subscription_id` – Azure subscription GUID

### SharePoint connection (Foundry Classic)

- `sharepoint_target` – SharePoint Online target URL used by the connection (typically the site/list endpoint you want indexed)
- `sharepoint_tenant_id` – Entra tenant ID (GUID)
- `sharepoint_client_id` – Entra app registration client/application ID (GUID)
- `sharepoint_client_secret` – Entra app registration client secret

## Quickstart

1) Authenticate to Azure:

```powershell
az login
```

2) Create a `terraform.tfvars` file:

```hcl
location            = "eastus"
subscription_id     = "00000000-0000-0000-0000-000000000000"

sharepoint_target        = "https://contoso.sharepoint.com/sites/MySite"
sharepoint_tenant_id     = "00000000-0000-0000-0000-000000000000"
sharepoint_client_id     = "00000000-0000-0000-0000-000000000000"
sharepoint_client_secret = "<secret>"
```

3) Deploy:

```powershell
terraform init
terraform validate
terraform plan
terraform apply
```

## Notes on SharePoint setup

The SharePoint “knowledge store” is created as a Foundry **Project Connection** with category `SharePointOnlineList`.

You must supply OAuth2 credentials from an Entra app registration that can read the SharePoint content you target. The exact permissions depend on whether you’re indexing a site, library, or list.

## Troubleshooting

- If `terraform plan` complains about missing variables, supply them using `-var` or a `.tfvars` file.
- If Azure authentication fails, run `az login` again or ensure your environment has the required Azure credentials.
- If the SharePoint connection deploys but cannot read content, verify the Entra app permissions and SharePoint access for the targeted site/list.
