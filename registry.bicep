// Deployed once, by you, from Cloud Shell. It creates the private registry,
// the identity the app uses to pull from it, and that identity's AcrPull role.
param location string = resourceGroup().location
param env string = 'dev'

var tags = {
  env: env
  series: 'learn-azure'
}

// Registry names are global, 5-50 letters and numbers, no dashes.
resource registry 'Microsoft.ContainerRegistry/registries@2023-07-01' = {
  name: 'acrlearnazure${uniqueString(resourceGroup().id)}'
  location: location
  tags: tags
  sku: {
    name: 'Basic'
  }
  properties: {
    adminUserEnabled: false
  }
}

resource pullIdentity 'Microsoft.ManagedIdentity/userAssignedIdentities@2023-01-31' = {
  name: 'id-acrpull-${env}'
  location: location
  tags: tags
}

// AcrPull: download images, nothing else.
var acrPullRoleId = subscriptionResourceId('Microsoft.Authorization/roleDefinitions', '7f951dda-4ed3-4680-a7ca-43fe172d538d')

resource pullRole 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(registry.id, pullIdentity.id, acrPullRoleId)
  scope: registry
  properties: {
    roleDefinitionId: acrPullRoleId
    principalId: pullIdentity.properties.principalId
    principalType: 'ServicePrincipal'
  }
}

output registryName string = registry.name
output loginServer string = registry.properties.loginServer
