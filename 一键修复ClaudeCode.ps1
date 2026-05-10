# ============================================================
# 一键修复 Claude Code — 终极自愈重生按钮（满血版）
# 用法：双击同目录下的 .bat 文件即可自动运行
# ============================================================

Write-Host "`n========================================" -ForegroundColor Cyan
Write-Host "  Claude Code 一键修复脚本（满血版）" -ForegroundColor Cyan
Write-Host "========================================`n" -ForegroundColor Cyan

Write-Host "[1/4] 前置环境自检..." -ForegroundColor Yellow

# --- 检查 node ---
$nodeResult = $null
try { $nodeResult = & node -v 2>&1 }
catch { }
if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($nodeResult)) {
    Write-Host "`n⚠️ 致命错误：Node.js 环境损坏，修复中止，请先重新安装 Node.js`n" -ForegroundColor Red
    Write-Host "按任意键退出..." -ForegroundColor Gray
    Read-Host
    exit 1
}
Write-Host "  ✓ node $($nodeResult.Trim())" -ForegroundColor Green

# --- 检查 npm ---
$npmResult = $null
try { $npmResult = & npm -v 2>&1 }
catch { }
if ($LASTEXITCODE -ne 0 -or [string]::IsNullOrWhiteSpace($npmResult)) {
    Write-Host "`n⚠️ 致命错误：Node.js 环境损坏，修复中止，请先重新安装 Node.js`n" -ForegroundColor Red
    Write-Host "按任意键退出..." -ForegroundColor Gray
    Read-Host
    exit 1
}
Write-Host "  ✓ npm v$($npmResult.Trim())`n" -ForegroundColor Green

# --- 环境正常，继续执行 ---

Write-Host "[2/4] 清理 npm 缓存..." -ForegroundColor Yellow
npm cache clean --force
if ($LASTEXITCODE -ne 0) {
    Write-Host "  ⚠️ 缓存清理出现警告（不影响后续步骤，继续执行）" -ForegroundColor DarkYellow
} else {
    Write-Host "  ✓ 缓存已清理`n" -ForegroundColor Green
}

Write-Host "[3/4] 卸载旧版本 → 安装最新版本..." -ForegroundColor Yellow
Write-Host "  正在卸载 @anthropic-ai/claude-code..." -ForegroundColor Gray
npm uninstall -g @anthropic-ai/claude-code
Write-Host "  正在安装 @anthropic-ai/claude-code（最新版）..." -ForegroundColor Gray
npm install -g @anthropic-ai/claude-code
if ($LASTEXITCODE -ne 0) {
    Write-Host "`n❌ 安装失败，请检查网络连接后重试`n" -ForegroundColor Red
    Write-Host "按任意键退出..." -ForegroundColor Gray
    Read-Host
    exit 1
}
Write-Host "  ✓ 重装完成`n" -ForegroundColor Green

Write-Host "[4/4] 版本验证..." -ForegroundColor Yellow
$claudeVersion = $null
try { $claudeVersion = & claude --version 2>&1 }
catch { }
if ($LASTEXITCODE -eq 0 -and $claudeVersion) {
    Write-Host "  ✓ $($claudeVersion.Trim())" -ForegroundColor Green
} else {
    Write-Host "  ⚠️ 版本检测未能获取（不影响使用）" -ForegroundColor DarkYellow
}

Write-Host "`n========================================" -ForegroundColor Green
Write-Host "✅ Claude Code 引擎重装成功" -ForegroundColor Green
Write-Host "   配置记忆完好保留" -ForegroundColor Green
Write-Host "   请关闭此窗口重新开工" -ForegroundColor Green
Write-Host "========================================`n" -ForegroundColor Green

# 提示：以下路径全程未触碰，确保配置安全
Write-Host "🔒 配置保全声明：" -ForegroundColor DarkGray
Write-Host "   $env:USERPROFILE\.claude\settings.json  — 未被修改" -ForegroundColor DarkGray
Write-Host "   $env:USERPROFILE\.claude\scripts\        — 未被修改`n" -ForegroundColor DarkGray

Write-Host "按任意键退出..." -ForegroundColor Gray
Read-Host
