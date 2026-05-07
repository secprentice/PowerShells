# Intune Remediation - Remediation Script
# Removes the 'GroupB' registry value to reduce the number of Windows Hello factors required for device unlock.
# HKLM:\SOFTWARE\Microsoft\Policies\PassportForWork\DeviceUnlock

$registryPath = "HKLM:\SOFTWARE\Microsoft\Policies\PassportForWork\DeviceUnlock"
$valueName    = "GroupB"

try {
    if (Test-Path -Path $registryPath) {
        Remove-ItemProperty -Path $registryPath -Name $valueName -ErrorAction Stop
        Write-Output "GroupB registry value removed successfully"
        exit 0
    }
    Write-Output "Registry path not found, no action needed"
    exit 0
}
catch {
    Write-Output "Error: $_"
    exit 1
}
