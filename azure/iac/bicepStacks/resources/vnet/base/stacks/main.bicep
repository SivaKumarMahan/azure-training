import {VnetParams} from '../types/types.bicep'

param vnetParams VnetParams

module vnet '../modules/vnet.bicep' = {
  name: 'vnet'
  params: {
    vnetParams: vnetParams
  }
}
