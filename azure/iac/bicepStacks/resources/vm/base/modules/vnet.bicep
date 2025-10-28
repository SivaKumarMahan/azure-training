import {VnetParams} from '../types/types.bicep'

param vnetParams VnetParams

param location string = vnetParams.location


resource vnet 'Microsoft.Network/virtualNetworks@2023-05-01' = {
  name: vnetParams.vnetName
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: [
        vnetParams.addressPrefix
      ]
    }
    subnets: [
      {
        name: vnetParams.subnetName
        properties: {
          addressPrefix: vnetParams.addressPrefix
        }
      }
    ]
  }
}
