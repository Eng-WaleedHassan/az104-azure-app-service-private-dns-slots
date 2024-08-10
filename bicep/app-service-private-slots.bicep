param location string = 'uaenorth'
param appName string = 'app-portal-mena-01'
param vnetIntegrationSubnetId string
param privateEndpointSubnetId string

resource plan 'Microsoft.Web/serverfarms@2023-12-01' = {
  name: 'asp-${appName}'
  location: location
  sku: { name: 'P1v3', tier: 'PremiumV3', capacity: 2 }
  properties: { zoneRedundant: true }
}

resource app 'Microsoft.Web/sites@2023-12-01' = {
  name: appName
  location: location
  identity: { type: 'SystemAssigned' }
  properties: {
    serverFarmId: plan.id
    httpsOnly: true
    publicNetworkAccess: 'Disabled'
    virtualNetworkSubnetId: vnetIntegrationSubnetId
    siteConfig: { minTlsVersion: '1.2', ftpsState: 'Disabled', alwaysOn: true, vnetRouteAllEnabled: true }
  }
}

resource staging 'Microsoft.Web/sites/slots@2023-12-01' = {
  parent: app
  name: 'staging'
  location: location
  identity: { type: 'SystemAssigned' }
  properties: { serverFarmId: plan.id, httpsOnly: true }
}
