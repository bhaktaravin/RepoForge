param(
    [string]$ProjectName,
    [string]$Frontend,
    [string]$Backend,
    [string]$CICD
)

Import-Module "$PSScriptRoot/modules/RepoUtils.psm1" -Force
Import-Module "$PSScriptRoot/modules/BranchUtils.psm1" -Force
Import-Module "$PSScriptRoot/modules/CICDTemplates.psm1" -Force
Import-Module "$PSScriptRoot/modules/Logger.psm1" -Force

Write-Host "🚀 Starting RepoForge..."

Initialize-Repo (Get-Location)
Create-GitHubRepo $ProjectName
Setup-Branches -Frontend $Frontend -Backend $Backend

if ($CICD) {
    Add-CICDTemplate -Type $CICD
}

Write-Log "RepoForge completed for $ProjectName"
Write-Host "✅ RepoForge setup complete!"
