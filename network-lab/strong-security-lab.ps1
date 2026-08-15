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
    Write-Host "`nPrivate analyzer and Zeek sensor are ready."
    docker compose -f $toolsCompose exec analyzer sh -lc 'nmap --version | head -1; tshark --version | head -1; suricata --build-info | head -1; tcpdump --version | head -1; mitmproxy --version; bettercap -version; ettercap -v | head -1'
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
