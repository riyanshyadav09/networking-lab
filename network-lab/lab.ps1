param(
  [ValidateSet('start', 'stop', 'status')]
  [string]$Action = 'start'
)

$ErrorActionPreference = 'Stop'
$namespace = 'network-lab'

switch ($Action) {
  'start' {
    docker compose up -d
    kubectl apply -f kubernetes/network-lab.yaml
    kubectl wait --for=condition=Available deployment/api,deployment/gateway,deployment/client -n $namespace --timeout=180s
    Write-Host "`nLab is running."
    docker compose ps
    kubectl get pods,svc -n $namespace
  }
  'stop' {
    docker compose down
    kubectl delete namespace $namespace --ignore-not-found
    Write-Host "`nLab resources stopped. Docker Desktop and Kubernetes remain available for the next exercise."
  }
  'status' {
    docker compose ps
    kubectl get pods,svc -n $namespace
  }
}
