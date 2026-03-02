$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$frontendDir = Join-Path $repoRoot 'frontend\react-library'
$backendDir = Join-Path $repoRoot 'backend\spring-boot-library'

$certPath = Join-Path $frontendDir 'ssl-localhost\localhost.crt'
$keyPath = Join-Path $frontendDir 'ssl-localhost\localhost.key'
$apiBaseUrl = 'https://localhost:8443'

function Stop-ProcessesOnPort {
    param(
        [Parameter(Mandatory = $true)]
        [int]$Port
    )

    $processIds = @()

    $connections = Get-NetTCPConnection -LocalPort $Port -ErrorAction SilentlyContinue
    if ($connections) {
        $processIds += $connections | Select-Object -ExpandProperty OwningProcess -Unique
    }

    $netstatLines = netstat -ano -p tcp | Select-String -Pattern ":$Port\s"
    foreach ($line in $netstatLines) {
        $parts = ($line.Line -split '\s+') | Where-Object { $_ -ne '' }
        if ($parts.Count -ge 5) {
            $candidatePid = 0
            if ([int]::TryParse($parts[-1], [ref]$candidatePid)) {
                $processIds += $candidatePid
            }
        }
    }

    $processIds = $processIds | Where-Object { $_ -gt 0 } | Select-Object -Unique
    if (-not $processIds) {
        return
    }

    foreach ($processId in $processIds) {
        if ($processId -and $processId -ne $PID) {
            try {
                Stop-Process -Id $processId -Force -ErrorAction Stop
                Write-Host "Stopped process $processId on port ${Port}" -ForegroundColor Yellow
            }
            catch {
                Write-Warning "Failed to stop process $processId on port ${Port}: $($_.Exception.Message)"
            }
        }
    }

    Start-Sleep -Milliseconds 500
}

if (-not (Test-Path $certPath)) {
    Write-Error "Missing certificate file: $certPath"
}

if (-not (Test-Path $keyPath)) {
    Write-Error "Missing private key file: $keyPath"
}

Stop-ProcessesOnPort -Port 8443
Stop-ProcessesOnPort -Port 3000

$backendCommand = @"
Set-Location '$backendDir'
`$env:SERVER_PORT = '8443'
`$env:SERVER_SSL_ENABLED = 'true'
`$env:SERVER_SSL_CERTIFICATE = '$certPath'
`$env:SERVER_SSL_CERTIFICATE_PRIVATE_KEY = '$keyPath'
.\mvnw.cmd spring-boot:run
"@

$frontendCommand = @"
Set-Location '$frontendDir'
`$env:HTTPS = 'true'
`$env:REACT_APP_API_BASE_URL = '$apiBaseUrl'
npx react-scripts start
"@

Start-Process powershell -ArgumentList '-NoExit', '-Command', $backendCommand | Out-Null
Start-Process powershell -ArgumentList '-NoExit', '-Command', $frontendCommand | Out-Null

Write-Host 'Started backend (https://localhost:8443) and frontend (https://localhost:3000) in separate PowerShell windows.' -ForegroundColor Green
