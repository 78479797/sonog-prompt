@echo off
chcp 65001 >nul
title SOnOg 图片反推 Skill - 一键安装器

echo ========================================================
echo     SOnOg · My Prompt Reverse 图片反推 Skill 一键安装
echo     联系（Q/V）：78479797
echo     正价开通 GPT 会员 ｜ 接定制更多设计类 SKILL
echo ========================================================
echo.
echo 正在自动安装到本机 AI 技能目录，请稍候...
echo.

powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$targets = @('antigravity'); " ^
  "if (Test-Path (Join-Path $env:USERPROFILE '.codex')) { $targets += 'codex' }; " ^
  "if (Test-Path (Join-Path $env:USERPROFILE '.claude')) { $targets += 'claude' }; " ^
  "& '%~dp0scripts\sync-skill.ps1' -Targets $targets"

if %errorlevel% neq 0 (
    echo.
    echo [安装失败] 请截图联系 Q/V：78479797 获取协助。
    pause
    exit /b 1
)

echo.
echo ========================================================
echo [安装成功！] 现在打开 Antigravity / Codex / Claude Code，
echo 新建对话发参考图并说：“用 my-prompt-reverse 反推这张图”即可！
echo ========================================================
echo.
pause
