@description('Custom type for Virtual Machine parameters')
@export()
type VmParams = {
  vmName: string
  location: string
  vmSize: string
  adminUsername: string
  adminPassword: string
  imageReference: {
    publisher: string
    offer: string
    sku: string
    version: string
  }
}

@description('Custom type for Nic parameters')
@export()
type NicParams = {
  nicName: string
  location: string
}

@description('Custom type for Subnet parameters')
@export()
type SubnetParams = {
  subnetName: string
  addressPrefix: string
}

@description('Custom type for Vnet parameters')
@export()
type VnetParams = {
  vnetName: string
  addressPrefix: string
}
