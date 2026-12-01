resource mysa 'Microsoft.Storage/storageAccounts@2025-01-01' = {
  name: saname
  location: RGLocation
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
  properties: {
    accessTier: 'Hot'
  }
}

@allowed([
  'SwedenCentral'
  'NorwayEast'
])
param RGLocation string = 'SwedenCentral'

var saname = 'sa${uniqueString(resourceGroup().id)}'
