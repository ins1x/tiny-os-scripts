# Disable hibernation on windows 11
Write-Host "Reducing disk activity"
try {
    powercfg /h off | Out-Null
    Write-Verbose "Hibernation disabled"
}
catch {
    Write-Warning "Failed to disable hibernation"
}