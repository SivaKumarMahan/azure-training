using '../stacks/main.bicep'

param storageParams = {
  storageName: 'storageimpresssico'
  kind: 'StorageV2'
  skuName: 'Standard_LRS'
}
