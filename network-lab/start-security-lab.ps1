param(
  [ValidateSet('start', 'stop', 'status')]
  [string]$Action = 'start'
)

$ErrorActionPreference = 'Stop'

switch ($Action) {
  'start' {
    & "$PSScriptRoot\secure-lab.ps1" start
    docker compose -f "$PSScriptRoot\security-tools\docker-compose.yml" up --build -d
    Write-Host "`nSecurity analyzer is ready."
    docker compose -f "$PSScriptRoot\security-tools\docker-compose.yml" exec analyzer sh -lc 'nmap --version | head -1; tshark --version | head -1; suricata --build-info | head -1; zeek --version'
  }
  'stop' {
    docker compose -f "$PSScriptRoot\security-tools\docker-compose.yml" down
    & "$PSScriptRoot\secure-lab.ps1" stop
  }
  'status' {
    & "$PSScriptRoot\secure-lab.ps1" status
    docker compose -f "$PSScriptRoot\security-tools\docker-compose.yml" ps
  }
}
