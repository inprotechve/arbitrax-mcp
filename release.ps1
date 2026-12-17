$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host "1. Pulling latest master..."
git pull origin master --tags

Write-Host "2. Bumping patch version..."
npm version patch -m "chore: release %s"

Write-Host "3. Pushing commit & tag to GitHub..."
git push origin master --tags

Write-Host "4. Triggering GitHub Actions npm Trusted Publishing workflow..."
gh workflow run publish.yml -R inprotechve/arbitrax-mcp
Write-Host "Done. Monitor with: gh run list -R inprotechve/arbitrax-mcp -L 3"
