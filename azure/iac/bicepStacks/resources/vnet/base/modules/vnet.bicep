import {VnetParams} from '../types/types.bicep'

param vnetParams VnetParams

param location string = resourceGroup().location

resource virtualNetwork 'Microsoft.Network/virtualNetworks@2023-05-01' = {
  name: vnetParams.vnetName
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: vnetParams.addressPrefixes
    }
    subnets: [for subnet in vnetParams.subnets: {
      name: subnet.name
      properties: {
        addressPrefix: subnet.addressPrefix
      }
    }]
  }
}
