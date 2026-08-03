# 多站点构建脚本 (PowerShell)
# 将 Landing Page、Note、Blog、Her 站点合并到 public/ 目录

$ErrorActionPreference = "Stop"

Write-Host "Building multi-site..." -ForegroundColor Cyan

# 清理旧的构建目录
if (Test-Path "public") {
    Remove-Item -Recurse -Force "public"
}
New-Item -ItemType Directory -Path "public" -Force | Out-Null

# 1. 构建 Landing Page（复制静态文件到根目录）
Write-Host "Building Landing Page..." -ForegroundColor Yellow
Copy-Item -Recurse -Path "sites/landing/*" -Destination "public/" -Force

# 2. 构建 Note 站点（MkDocs）
Write-Host "Building Note..." -ForegroundColor Yellow
Push-Location "sites/note"
try {
    mkdocs build --site-dir "../../public/note"
    if ($LASTEXITCODE -ne 0) { throw "MkDocs build failed with exit code $LASTEXITCODE" }
} finally {
    Pop-Location
}

# 3. 构建 Blog 站点（Hugo）
Write-Host "Building Blog..." -ForegroundColor Yellow
Push-Location "sites/blog"
try {
    hugo --ignoreCache --minify --baseURL "/blog/" -d "../../public/blog"
    if ($LASTEXITCODE -ne 0) { throw "Blog build failed with exit code $LASTEXITCODE" }
} finally {
    Pop-Location
}

# 4. 构建 Her 站点（Hugo）
Write-Host "Building Her..." -ForegroundColor Yellow
Push-Location "sites/her"
try {
    hugo --ignoreCache --minify --baseURL "/her/" -d "../../public/her"
    if ($LASTEXITCODE -ne 0) { throw "Her build failed with exit code $LASTEXITCODE" }
} finally {
    Pop-Location
}

# 5. 创建 CNAME 文件
"tarduspura.me" | Out-File -FilePath "public/CNAME" -Encoding ASCII -NoNewline

Write-Host ""
Write-Host "Build complete: public/" -ForegroundColor Green
Write-Host ""
Write-Host "Output:" -ForegroundColor Cyan
Write-Host "  public/           - Landing Page"
Write-Host "  public/note/      - Note (MkDocs)"
Write-Host "  public/blog/      - Blog (Hugo)"
Write-Host "  public/her/       - Her (Hugo)"
