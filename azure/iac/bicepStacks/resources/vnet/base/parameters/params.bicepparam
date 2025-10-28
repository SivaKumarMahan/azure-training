using '../stacks/main.bicep'

param vnetParams = {
vnetName: 'vnet-impressico'
location: 'eastus'
addressPrefixes : [
  '10.1.0.0/16'
]
subnets: [
  {
    name: 'app-subnet'
    addressPrefix: '10.1.1.0/24'
  }
  {
    name: 'db-subnet'
    addressPrefix: '10.1.2.0/24'
  }
]
}
