param(
  [ValidateSet('start', 'stop', 'status')]
  [string]$Action = 'start'
)

$ErrorActionPreference = 'Stop'
$toolsCompose = "$PSScriptRoot\security-tools-stable\docker-compose.yml"

switch ($Action) {
  'start' {
    & "$PSScriptRoot\secure-lab.ps1" start
    docker compose -f $toolsCompose up --build -d
    Write-Host "`nPrivate security lab is ready."
    docker compose -f $toolsCompose exec analyzer sh -lc 'nmap --version | head -1; tshark --version | head -1; suricata --build-info | head -1; bettercap -version; mitmproxy --version'
    docker compose -f $toolsCompose exec zeek zeek --version
  }
  'stop' {
    docker compose -f $toolsCompose down
    & "$PSScriptRoot\secure-lab.ps1" stop
  }
  'status' {
    & "$PSScriptRoot\secure-lab.ps1" status
    docker compose -f $toolsCompose ps
  }
}
