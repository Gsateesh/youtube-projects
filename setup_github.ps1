# ============================================================
# GitHub Setup Script for "Youtube Projects"
# ============================================================

$projectPath = "C:\Users\ADMIN\Desktop\Claude Projects\Youtube Projects"
$repoName = "youtube-projects"
$githubUser = "gsateesh"

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  GitHub Setup for: Youtube Projects" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Initialize git repo
Set-Location $projectPath
Write-Host "[1/4] Initializing git repository..." -ForegroundColor Yellow
git init
git config user.name "Sateesh G"
git config user.email "g.sateesh536@gmail.com"

# Step 2: Initial commit
Write-Host ""
Write-Host "[2/4] Staging files and creating initial commit..." -ForegroundColor Yellow
git add .
git commit -m "Initial commit: Youtube Projects"

# Step 3: Open GitHub to create repo
Write-Host ""
Write-Host "[3/4] Opening GitHub to create your new repository..." -ForegroundColor Yellow
Write-Host ""
Write-Host "  In the browser that opens:" -ForegroundColor White
Write-Host "  - Repository name: $repoName" -ForegroundColor Green
Write-Host "  - Visibility: Public" -ForegroundColor Green
Write-Host "  - Do NOT check 'Add README' or any other files" -ForegroundColor Green
Write-Host "  - Click 'Create repository'" -ForegroundColor Green
Write-Host ""
Start-Process "https://github.com/new"

# Step 4: Wait for user to create repo, then push
Write-Host ""
Read-Host "Press ENTER after you've created the repository on GitHub"

Write-Host ""
Write-Host "[4/4] Connecting to GitHub and pushing your project..." -ForegroundColor Yellow
git branch -M main
git remote add origin "https://github.com/$githubUser/$repoName.git"
git push -u origin main

Write-Host ""
Write-Host "========================================" -ForegroundColor Green
Write-Host "  SUCCESS! Your project is on GitHub!" -ForegroundColor Green
Write-Host "  https://github.com/$githubUser/$repoName" -ForegroundColor Green
Write-Host "========================================" -ForegroundColor Green
Write-Host ""
Read-Host "Press ENTER to close"
