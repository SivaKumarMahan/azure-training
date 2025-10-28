import {NicParams} from '../types/types.bicep'

param nicParams NicParams

param location string = nicParams.location


resource nic 'Microsoft.Network/networkInterfaces@2023-05-01' = {
  name: nicParams.nicName
  location: location
  properties: {
    ipConfigurations: [
      {
        name: 'ipconfig1'
        properties: {
          subnet: {
            id: nicParams.subnet.id
          }
          privateIPAllocationMethod: 'Dynamic'
        }
      }
    ]
  }
}
