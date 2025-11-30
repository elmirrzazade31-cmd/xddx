# Git quraşdırıldıqdan sonra bu skripti işə salın
# Bu skript layihəni GitHub-a push edəcək

Write-Host "GitHub-a push edilir..." -ForegroundColor Green

# Git-in quraşdırıldığını yoxla
try {
    $gitVersion = git --version
    Write-Host "Git tapıldı: $gitVersion" -ForegroundColor Green
} catch {
    Write-Host "XƏTA: Git quraşdırılmamışdır!" -ForegroundColor Red
    Write-Host "Zəhmət olmasa əvvəlcə Git quraşdırın:" -ForegroundColor Yellow
    Write-Host "  winget install --id Git.Git --source winget" -ForegroundColor Cyan
    exit 1
}

# Remote-un düzgün əlavə olunduğunu yoxla
$remoteUrl = git remote get-url origin 2>$null
if ($LASTEXITCODE -ne 0) {
    Write-Host "GitHub remote əlavə edilir..." -ForegroundColor Yellow
    git remote add origin https://github.com/elmirrzazade31-cmd/Go-Azerbaycan-.git
} else {
    Write-Host "Remote URL: $remoteUrl" -ForegroundColor Cyan
}

# Branch-i main olaraq təyin et
Write-Host "Branch yoxlanılır..." -ForegroundColor Yellow
git branch -M main

# Bütün faylları stage et
Write-Host "Fayllar stage edilir..." -ForegroundColor Yellow
git add .

# Commit status-u yoxla
$status = git status --porcelain
if ($status) {
    Write-Host "Commit yaradılır..." -ForegroundColor Yellow
    git commit -m "Initial commit - AzerTourismSite layihəsi"
} else {
    Write-Host "Commit ediləcək dəyişiklik yoxdur." -ForegroundColor Cyan
}

# GitHub-a push et
Write-Host "GitHub-a push edilir..." -ForegroundColor Yellow
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "`nSUCCESS! Layihə uğurla GitHub-a yükləndi!" -ForegroundColor Green
    Write-Host "Repository: https://github.com/elmirrzazade31-cmd/Go-Azerbaycan-" -ForegroundColor Cyan
} else {
    Write-Host "`nXƏTA: Push zamanı problem yarandı." -ForegroundColor Red
    Write-Host "Zəhmət olmasa GitHub credentials-ını yoxlayın." -ForegroundColor Yellow
}

