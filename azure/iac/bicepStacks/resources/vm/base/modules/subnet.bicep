import {SubnetParams} from '../types/types.bicep'

param subnetParams SubnetParams

resource subnet 'Microsoft.Network/virtualNetworks/subnets@2023-05-01' = {
  name: subnetParams.subnetName
  properties: {
    addressPrefix: subnetParams.addressPrefix
  }
}
