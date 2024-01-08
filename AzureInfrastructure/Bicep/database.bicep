param serverName string
param adminLogin string
param adminPassword string

resource sqlServer 'Microsoft.Sql/servers@2019-06-01-preview' = {
  name: serverName
  location: resourceGroup().location
  properties: {
    administratorLogin: adminLogin
    administratorLoginPassword: adminPassword
    version: '12.0'
  }
}

output sqlServerFqdn string = sqlServer.properties.fullyQualifiedDomainName
