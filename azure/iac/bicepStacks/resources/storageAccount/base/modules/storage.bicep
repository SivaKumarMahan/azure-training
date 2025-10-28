import {StorageParams} from '../types/types.bicep'


param storageParams StorageParams

param location string = resourceGroup().location

resource storage 'Microsoft.Storage/storageAccounts@2022-09-01' = {
  name: storageParams.storageName
  location: location
  kind: storageParams.kind
  sku: {
    name: storageParams.skuName
  }
}

output id string = storage.id
