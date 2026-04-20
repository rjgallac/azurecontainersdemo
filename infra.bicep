param environment_name string = 'azure-containers-demo'
param location string = 'uksouth'
param container_image string = 'ghcr.io/rjgallac/azurecontainersdemo/azurecontainersdemobackend:0.0.1'

resource environment 'Microsoft.App/managedEnvironments@2022-03-01' = {
  name: environment_name
  location: location
  properties: { }
}

resource nginxContainerApp 'Microsoft.App/containerApps@2022-03-01' = {
  name: '${environment_name}-app'
  location: location
  properties: {
    managedEnvironmentId: environment.id
    configuration: {
      ingress: {
        external: true
        targetPort: 8080
      }
    }
    template: {
      containers: [
        {
          image: container_image
          name: 'azurecontainersdemobackend'
          resources: {
            cpu: '0.25'
            memory: '0.5Gi'
          }
        }
      ]
      scale: {
        minReplicas: 0
        maxReplicas: 1
      }
    }
  }
}
