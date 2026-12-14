@echo off
chcp 65001 >nul
echo ========================================================
echo   Uploading NTI AI for Business Archive to GitHub...
echo   Target Repo: VhmedSherif/nti-ai-for-business (Private)
echo ========================================================

cd /d "%~dp0"

if not exist ".git" (
    git init
    git branch -M main
)

git add -A
git status --short
git commit -m "Sync NTI AI for Business Classroom sessions, labs, and assignments" 2>nul

where gh >nul 2>nul
if %ERRORLEVEL% EQU 0 (
    gh repo view VhmedSherif/nti-ai-for-business >nul 2>nul
    if %ERRORLEVEL% NEQ 0 (
        echo Creating new private repository VhmedSherif/nti-ai-for-business...
        gh repo create VhmedSherif/nti-ai-for-business --private --source=. --remote=origin --push
    ) else (
        git remote remove origin 2>nul
        git remote add origin https://github.com/VhmedSherif/nti-ai-for-business.git
        git push -u origin main
    )
) else (
    echo GitHub CLI [gh] not found. Using standard git push...
    echo Make sure https://github.com/VhmedSherif/nti-ai-for-business exists first!
    git remote remove origin 2>nul
    git remote add origin https://github.com/VhmedSherif/nti-ai-for-business.git
    git push -u origin main
)

echo.
echo Done! Press any key to close.
pause >nul
