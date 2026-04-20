$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$frontendDir = Join-Path $repoRoot 'frontend\react-library'
$backendDir = Join-Path $repoRoot 'backend\spring-boot-library'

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

Stop-ProcessesOnPort -Port 8443
Stop-ProcessesOnPort -Port 3000

$backendCommand = @"
Set-Location '$backendDir'
Remove-Item Env:SERVER_SSL_CERTIFICATE -ErrorAction SilentlyContinue
Remove-Item Env:SERVER_SSL_CERTIFICATE_PRIVATE_KEY -ErrorAction SilentlyContinue
Remove-Item Env:SERVER_SSL_KEY_STORE -ErrorAction SilentlyContinue
Remove-Item Env:SERVER_SSL_KEY_STORE_PASSWORD -ErrorAction SilentlyContinue
Remove-Item Env:SERVER_SSL_KEY_STORE_TYPE -ErrorAction SilentlyContinue
Remove-Item Env:SERVER_SSL_KEY_ALIAS -ErrorAction SilentlyContinue
.\mvnw.cmd spring-boot:run
"@

$frontendCommand = @"
Set-Location '$frontendDir'
npm start
"@

Start-Process powershell -ArgumentList '-NoExit', '-Command', $backendCommand | Out-Null
Start-Process powershell -ArgumentList '-NoExit', '-Command', $frontendCommand | Out-Null

Write-Host 'Started backend (https://localhost:8443) and frontend (https://localhost:3000) in separate PowerShell windows.' -ForegroundColor Green
