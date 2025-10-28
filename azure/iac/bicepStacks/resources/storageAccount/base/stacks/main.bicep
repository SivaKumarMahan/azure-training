import {StorageParams} from '../types/types.bicep'

param storageParams StorageParams

module storage '../modules/storage.bicep' = {
  name: 'StorageAccount'
  params: {
    storageParams: storageParams
  }
}
