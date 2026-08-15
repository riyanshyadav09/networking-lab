param(
  [ValidateSet('start', 'stop', 'status')]
  [string]$Action = 'start'
)

$ErrorActionPreference = 'Stop'
$namespace = 'network-lab'
$composeFiles = @('-f', 'docker-compose.yml', '-f', 'docker-compose.override.yml', '-f', 'docker-compose.private.yml')

switch ($Action) {
  'start' {
    docker compose @composeFiles up -d
    kubectl apply -f kubernetes/network-lab.yaml
    kubectl wait --for=condition=Available deployment --all -n $namespace --timeout=180s
    Write-Host "`nPrivate lab is running on http://127.0.0.1:8080 only."
    docker compose @composeFiles ps
    kubectl get pods,svc -n $namespace
  }
  'stop' {
    docker compose @composeFiles down
    kubectl delete namespace $namespace --ignore-not-found
    Write-Host "`nPrivate lab resources stopped."
  }
  'status' {
    docker compose @composeFiles ps
    kubectl get pods,svc -n $namespace
  }
}
