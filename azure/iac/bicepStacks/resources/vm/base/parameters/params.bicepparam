using '../stacks/main.bicep'

param vmParams = {
  vmName: 'vmsiva'
  location: 'eastus'
  vmSize: 'Standard_DS1_v2'
  adminUsername: 'userimpressico'
  adminPassword: 'userImpressico@1234'
  imageReference: {
    publisher: 'MicrosoftWindowsServer'
    offer: 'WindowsServer'
    sku: '2019-Datacenter'
    version: 'latest'
  }
}

param nicParams = {
  nicName: 'nic-siva'
  location: 'eastus'

}

param subnetParams = {
  subnetName: 'subnet-siva'
  addressPrefix: '10.0.0.0/24'

}

param vnetParams = {
  vnetName: 'vnet-siva'
  addressPrefix: ''
}
