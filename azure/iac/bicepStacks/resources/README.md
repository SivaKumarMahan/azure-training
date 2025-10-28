# Storage Account Bicep Stack Deployment
This provides a modular **Bicep template** for deploying an **Azure Storage Account**.
It follows a structured approach with **modules**, **types**, and **parameter files** for reusability.

---
## Files included
- **stacks/main.bicep**: Acts as the main entry point for deploying the Storage Account module.
- **params.bicepparam**: The parameter file containing values for deployment.
- **types/types.bicep**: Defines the custom type for the Storage Account.
- **modules/storage.bicep**: The Bicep module that provisions the Storage Account resource.

## Parameters
| Name                 | Type   | Description                                                                 |
|----------------------|--------|-----------------------------------------------------------------------------|
| `storageAccountName` | string | Name of the Storage Account. Must be globally unique.                        |
| `location`           | string | Azure region where the Storage Account will be deployed.                     |
| `sku`                | string | Defines the SKU (performance tier) of the Storage Account (e.g., `Standard_LRS`). |
| `kind`               | string | Defines the kind of the Storage Account (e.g., `StorageV2`, `BlobStorage`).  |
| `accessTier`         | string | Access tier for the Storage Account (`Hot` or `Cool`).                       |
| `enableHttpsTrafficOnly` | bool | Specifies if HTTPS traffic should be enforced (`true` by default).           |
| `tags`               | object | Key-value pairs of tags to apply to the Storage Account.                      |


## Deployment
You can deploy the Storage Account using **Azure CLI**

1. To See the planned changes:
```sh
az deployment group what-if --name storageAccount-< username > --resource-group azure-training --template-file azure/iac/bicepStacks/resources/storageAccount/< username >/stacks/main.bicep --parameters azure/iac/bicepStacks/resources/storageAccount/< username >/parameters/params.bicepparam
```
Replace the < username > with newly created folder name in the above command.

2. To Create a stack:
```sh
az stack group create --name storageAccount-< username > --resource-group azure-training --template-file azure/iac/bicepStacks/resources/storageAccount/< username >/stacks/main.bicep --parameters azure/iac/bicepStacks/resources/storageAccount/< username >/parameters/params.bicepparam --deny-settings-mode none --action-on-unmanage deleteAll
```
Replace the < username > with newly created folder name in the above command.

3. To delete a stack:
```sh
az stack group delete --name storageAccount-< username > --resource-group azure-training --action-on-unmanage deleteAll --yes
```
Replace the < username > with newly created folder name in the above command.
## Note:
Azure Storage Account names must follow strict rules:
  - Between 3 and 24 characters
  - Only lowercase letters and numbers
  - No uppercase letters, special characters, or spaces

# Azure Virtual Network (VNet) Deployment using Bicep
This Bicep setup provisions an **Azure Virtual Network (VNet)** with custom address space and subnets.
It uses modularized Bicep files (`modules`, `stacks`, and `types`) to ensure reusable and maintainable infrastructure code.

---

## Files included
- **stacks/main.bicep**: The main entry point for deploying the VNet module.
- **params.bicepparam**: The parameter file containing values for deployment.
- **types/types.bicep**: Defines the custom type `VnetParams` for the Virtual Network.
- **modules/vnet.bicep**: The Bicep module that provisions the Virtual Network resource.

---

## Parameters
| Name             | Type   | Description |
|------------------|--------|-------------|
| `vnetName`       | string | Name of the Virtual Network. |
| `location`       | string | Azure region where the VNet will be deployed. |
| `addressPrefixes`| array  | Array of address spaces for the Virtual Network. |
| `subnets`        | array  | List of subnets with name and address prefix. |

---

## Template Details
The template creates:
- **Microsoft.Network/virtualNetworks**
  - Configurable **address space**
  - Multiple **subnets** with name and CIDR blocks

---

## Deployment
You can deploy the VNet using **Azure CLI**

1. To See the planned changes:
```sh
az deployment group what-if --name vnet-< username > --resource-group azure-training --template-file azure/iac/bicepStacks/resources/vnet/< username >/stacks/main.bicep --parameters azure/iac/bicepStacks/resources/vnet/< username >/parameters/params.bicepparam
```
Replace the < username > with newly created folder name in the above command.

2. To Create a stack:
```sh
az stack group create --name vnet-< username > --resource-group azure-training --template-file azure/iac/bicepStacks/resources/vnet/< username >/stacks/main.bicep --parameters azure/iac/bicepStacks/resources/vnet/< username >/parameters/params.bicepparam --deny-settings-mode none --action-on-unmanage deleteAll
```
Replace the < username > with newly created folder name in the above command.

3. To delete a stack:
```sh
az stack group delete --name vnet-< username > --resource-group azure-training --action-on-unmanage deleteAll --yes
```
Replace the < username > with newly created folder name in the above command.
