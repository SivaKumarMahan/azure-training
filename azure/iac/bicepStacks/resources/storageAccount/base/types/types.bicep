@description('Custom type for Storage Account')
@export()
type StorageParams = {
  storageName: string
  kind: string
  skuName: string
}
