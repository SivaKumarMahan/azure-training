# Training

## Infrastructure as Code (IaC)
This IaC repository contains Bicep templates along with bicep stacks for provisioning Azure resources. The structure is organized by resource type and IaC style.

Root: azure/

## Directory Structure
- [IAC](./azure/iac/)

    - [bicep](./azure/iac/bicep/)
        Contains reusable Bicep templates for resources like Key Vault and Storage Account.
        - [keyVault](./azure/iac/bicep/resources/keyvault/)
        - [storageAccount](./azure/iac/bicep/resources/storageAccount/)
        - [README.md](./azure/iac/bicep/resources/README.md/)
            Contains bicep information for all resources

    - [bicepStacks](./azure/iac/bicepStacks/)
        Contains modularized stacks for deploying resources.
        - [storageAccount](./azure/iac/bicepStacks/resources/storageAccount/)
        - [vnet](./azure/iac/bicepStacks/resources/vnet/)
        - [README.md](./azure/iac/bicepStacks/resources/README.md/)
            Contains bicep stack information for all resources