
https://medium.com/@deepak1812002/get-started-with-github-ghcr-an-alternative-of-dockerhub-f7d5b2198b9a

docker login ghcr.io -u USERNAME -p YOUR_PAT


docker build -t ghcr.io/USERNAME/REPO_NAME/IMAGE_NAME:TAG .
docker build -t ghcr.io/rjgallac/azurecontainersdemo/azurecontainersdemobackend:0.0.1 .

docker push ghcr.io/rjgallac/azurecontainersdemo/azurecontainersdemobackend:0.0.1

http://ghcr.io/rjgallac/azurecontainersdemo/azurecontainersdemobackend

deploy

az deployment group create --resource-group rg-azurecontainerappdemo --template-file infra.bicep

to remove

az group delete --name rg-azurecontainerappdemo

az deployment group delete --resource-group rg-azurecontainerappdemo --name infra