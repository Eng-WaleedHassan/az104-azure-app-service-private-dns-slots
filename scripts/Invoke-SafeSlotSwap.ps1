<#
.SYNOPSIS
    Warms up staging slot, verifies HTTP 200 health endpoint, and performs zero-downtime slot swap.
#>
param([string]$ResourceGroup = "rg-apps-mena-01", [string]$WebAppName = "app-portal-mena-01")
$url = "https://$WebAppName-staging.azurewebsites.net/health"
$resp = Invoke-WebRequest -Uri $url -UseBasicParsing -TimeoutSec 20
if ($resp.StatusCode -eq 200) {
    Switch-AzWebAppSlot -ResourceGroupName $ResourceGroup -Name $WebAppName -SourceSlotName "staging" -DestinationSlotName "production"
    Write-Host "Zero-downtime swap completed successfully." -ForegroundColor Green
} else { throw "Staging health check failed with status $($resp.StatusCode)" }
