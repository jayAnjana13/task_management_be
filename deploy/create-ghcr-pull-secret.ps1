param(
  [Parameter(Mandatory = $true)]
  [string]$GitHubUser,

  [Parameter(Mandatory = $true)]
  [string]$Pat,

  [string]$Namespace = "task",
  [string]$Email = "ci@example.com"
)

kubectl create namespace $Namespace --dry-run=client -o yaml | kubectl apply -f -

kubectl create secret docker-registry ghcr-pull-secret `
  --namespace=$Namespace `
  --docker-server=ghcr.io `
  --docker-username=$GitHubUser `
  --docker-password=$Pat `
  --docker-email=$Email `
  --dry-run=client -o yaml | kubectl apply -f -

Write-Host "Created/updated secret ghcr-pull-secret in namespace '$Namespace'."
Write-Host "Easier for learning: make the GHCR package Public and remove imagePullSecrets from deployment.yaml."
