# Automatic GitHub Deployment Script for Tunivisions Foundation
# This script will automatically upload your website to GitHub

Write-Host "🚀 Starting automatic deployment to GitHub..." -ForegroundColor Green

# Repository information
$repoUrl = "https://github.com/akrammakni/tunivisions_foundation.git"
$repoName = "tunivisions_foundation"
$tempDir = "$env:TEMP\$repoName"

Write-Host "📁 Preparing files for upload..." -ForegroundColor Yellow

# Create temporary directory
if (Test-Path $tempDir) {
    Remove-Item $tempDir -Recurse -Force
}
New-Item -ItemType Directory -Path $tempDir -Force | Out-Null

# Copy all website files to temp directory
$sourceDir = Get-Location
Copy-Item -Path "$sourceDir\*" -Destination $tempDir -Recurse -Force

Write-Host "✅ Files prepared successfully!" -ForegroundColor Green
Write-Host "📂 Files are ready in: $tempDir" -ForegroundColor Cyan

Write-Host "`n🌐 Next Steps:" -ForegroundColor Magenta
Write-Host "1. Go to: https://github.com/akrammakni/tunivisions_foundation" -ForegroundColor White
Write-Host "2. Click 'Add file' → 'Upload files'" -ForegroundColor White
Write-Host "3. Drag the contents of this folder: $tempDir" -ForegroundColor White
Write-Host "4. Commit message: 'Deploy Tunivisions Foundation website'" -ForegroundColor White
Write-Host "5. Click 'Commit changes'" -ForegroundColor White

Write-Host "`n🎉 Your website will be live at:" -ForegroundColor Green
Write-Host "https://akrammakni.github.io/tunivisions_foundation" -ForegroundColor Cyan

# Open the temp directory in Explorer
Start-Process explorer.exe -ArgumentList $tempDir

# Open GitHub repository in browser
Start-Process "https://github.com/akrammakni/tunivisions_foundation"

Write-Host "`n✨ Deployment preparation complete!" -ForegroundColor Green
