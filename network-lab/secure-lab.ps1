param(
  [ValidateSet('start', 'stop', 'status')]
  [string]$Action = 'start'
)

$ErrorActionPreference = 'Stop'
$namespace = 'network-lab'

switch ($Action) {
  'start' {
    docker compose -f docker-compose.secure.yml up -d
    kubectl apply -f kubernetes/network-lab.yaml
    kubectl wait --for=condition=Available deployment --all -n $namespace --timeout=180s
    Write-Host "`nPrivate lab is running on http://127.0.0.1:8080 only."
    docker compose -f docker-compose.secure.yml ps
    kubectl get pods,svc -n $namespace
  }
  'stop' {
    docker compose -f docker-compose.secure.yml down
    kubectl delete namespace $namespace --ignore-not-found
    Write-Host "`nPrivate lab resources stopped."
  }
  'status' {
    docker compose -f docker-compose.secure.yml ps
    kubectl get pods,svc -n $namespace
  }
}
