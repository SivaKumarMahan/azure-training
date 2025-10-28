import {VmParams, NicParams, SubnetParams, VnetParams} from '../types/types.bicep'

param vmParams VmParams
param nicParams NicParams
param subnetParams SubnetParams
param vnetParams VnetParams

module vm '../modules/vm.bicep' = {
  name: 'vm'
  params: {
    vmParams: vmParams
  }
}

module nic '../modules/nic.bicep' = {
  name: 'nic'
  params: {
   nicParams: nicParams
  }
}
module subnet '../modules/subnet.bicep' = {
  name: 'subnet'
  params: {
    subnetParams: subnetParams
  }
}
module vnet '../modules/vnet.bicep' = {
  name: 'vnet'
  params: {
    vnetParams: vnetParams
  }
}
output vmId string = resourceId('Microsoft.Compute/virtualMachines', vmParams.vmName)
