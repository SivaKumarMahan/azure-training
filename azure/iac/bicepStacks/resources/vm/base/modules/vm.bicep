import {VmParams} from '../types/types.bicep'

param vmParams VmParams

param location string = vmParams.location

resource vm 'Microsoft.Compute/virtualMachines@2021-03-01' = {
  name: vmParams.vmName
  location: location
  properties: {
    hardwareProfile: {
      vmSize: vmParams.vmSize
    }
    storageProfile: {
      imageReference: {
        publisher: vmParams.imageReference.publisher
        offer: vmParams.imageReference.offer
        sku: vmParams.imageReference.sku
        version: vmParams.imageReference.version
      }
      osDisk: {
        createOption: 'FromImage'
        managedDisk: {
          storageAccountType: 'Standard_LRS'
        }
      }
    }
    osProfile: {
      computerName: vmParams.vmName
      adminUsername: vmParams.adminUsername
      adminPassword: vmParams.adminPassword
    }
    networkProfile: {
      networkInterfaces: [
        {
          id: vmParams.nic.id
        }
      ]
    }
  }
}

output vmId string = vm.id
output nicId string = vmParams.nic.id
output subnetId string = vmParams.subnet.id
output vnetId string = vmParams.vnet.id
