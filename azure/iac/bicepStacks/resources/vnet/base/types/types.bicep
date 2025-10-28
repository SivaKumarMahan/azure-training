@description('Custom type for Storage Account')
@export()
type VnetParams = {
  vnetName: string
  location: string
  addressPrefixes: array
  subnets: array
}
