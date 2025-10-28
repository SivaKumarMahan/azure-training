# Azure Key Vault Deployment using Bicep
This Bicep template deploys an **Azure Key Vault** with the following configurations:
- Standard SKU
- Purge protection enabled
- Soft delete enabled (90-day retention)
- No default access policies

---

## Files included
- **keyvault.bicep**: The main Bicep template that defines the Key Vault resource.
- **params.bicepparam**: The parameter file containing values for deployment.

---

## Parameters
| Name          | Type   | Default                       | Description |
|---------------|--------|-------------------------------|-------------|
| `keyVaultName`| string | N/A                           | Name of the Key Vault. Must be globally unique. |
| `location`    | string | `resourceGroup().location`    | Azure region where the Key Vault will be deployed. |

---

## Template Details
The template creates:
- **Microsoft.KeyVault/vaults**
  - SKU: `standard`
  - `softDeleteRetentionInDays`: 90
  - `enablePurgeProtection`: true
  - `accessPolicies`: [] (empty by default)

---

## Deployment
You can deploy the Keyvault using **Azure CLI**
```sh
az deployment group create --template-file azure/iac/bicep/resources/keyvault/< username >/keyvault.bicep --parameters azure/iac/bicep/resources/keyvault/< username>/params.bicepparam --resource-group azure-training
```
Replace the < username > with newly created folder name in the above command.


# Azure Storage Account Deployment using Bicep
This Bicep template deploys an **Azure Storage Account** with the following configurations:
- Standard SKU (Locally Redundant Storage)
- Hierarchical namespace disabled
- TLS 1.2 enforced
- Minimum TLS version 1.2
- Public access disabled
- Default network access set to `Allow`

---

## Files Included
- **storage.bicep**: The main Bicep template that defines the Storage Account resource.
- **params.bicepparam**: The parameter file containing values for deployment.

---

## Parameters
| Name                | Type   | Default                    | Description |
|---------------------|--------|----------------------------|-------------|
| `storageAccountName`| string | N/A                        | Name of the Storage Account. Must be globally unique. |
| `location`          | string | `resourceGroup().location` | Azure region where the Storage Account will be deployed. |

---

## Template Details
The template creates:
- **Microsoft.Storage/storageAccounts**
  - SKU: `Standard_LRS`
  - Kind: `StorageV2`
  - `supportsHttpsTrafficOnly`: true
  - `minimumTlsVersion`: TLS1_2
  - `allowBlobPublicAccess`: false
  - `isHnsEnabled`: false
  - `networkAcls`: defaultAction set to `Allow`

---

## Deployment
You can deploy the Storage Account using **Azure CLI**
```sh
az deployment group create --template-file azure/iac/bicep/resources/storageAccount/< username >/storageAccount.bicep --parameters azure/iac/bicep/resources/storageAccount/< username >/params.bicepparam --resource-group azure-training
```
Replace the < username > with newly created folder name in the above command.

## Note:
Azure Storage Account names must follow strict rules:
  - Between 3 and 24 characters
  - Only lowercase letters and numbers
  - No uppercase letters, special characters, or spaces
