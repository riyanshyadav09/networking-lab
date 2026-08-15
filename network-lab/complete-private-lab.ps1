param(
  [ValidateSet('start', 'stop', 'status')]
  [string]$Action = 'start'
)

$ErrorActionPreference = 'Stop'
$toolsCompose = "$PSScriptRoot\security-tools-complete\docker-compose.yml"

switch ($Action) {
  'start' {
    & "$PSScriptRoot\secure-lab.ps1" start
    docker compose -f $toolsCompose up --build -d
    docker compose -f $toolsCompose exec analyzer ettercap -v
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
