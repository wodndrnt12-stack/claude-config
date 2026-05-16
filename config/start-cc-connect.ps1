$logDir = "$env:USERPROFILE\.cc-connect"
$timestamp = Get-Date -Format "yyyyMMdd_HHmmss"
$stdoutLog = "$logDir\stdout_$timestamp.log"
$stderrLog = "$logDir\stderr_$timestamp.log"

$mutex = New-Object System.Threading.Mutex($false, "Global\cc-connect-green")
if (-not $mutex.WaitOne(0)) {
    exit 0
}

try {
    $ccExe = (Get-Command cc-connect -ErrorAction Stop).Source
    $proc = Start-Process -FilePath $ccExe -NoNewWindow -PassThru -RedirectStandardOutput $stdoutLog -RedirectStandardError $stderrLog
    $proc.WaitForExit()
} finally {
    $mutex.ReleaseMutex()
    $mutex.Dispose()
}
