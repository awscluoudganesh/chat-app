@echo off
setlocal enabledelayedexpansion

:: Enable ANSI colors (Windows 10+)
for /f "tokens=2 delims=[]" %%i in ('ver') do set "ver=%%i"
if "%ver%" GEQ "10.0.10586" (
    >nul reg add HKCU\Console /v VirtualTerminalLevel /t REG_DWORD /d 1 /f
)

:: Color codes
set "GREEN=[92m"
set "RED=[91m"
set "YELLOW=[93m"
set "RESET=[0m"

echo =====================================================
echo   VERIFYING FULL STACK + DEVOPS ENVIRONMENT (WINDOWS)
echo =====================================================

:: -------- Function: Check Tool --------
set "summary="

call :checkTool "Java" "where java"
call :checkTool "Maven" "where mvn"
call :checkTool "Node.js" "where node"
call :checkTool "npm" "where npm"
call :checkTool "Git" "where git"
call :checkTool "PostgreSQL" "where psql"
call :checkTool "Docker" "where docker"
call :checkTool "kubectl" "where kubectl"
call :checkTool "Helm" "where helm"
call :checkTool "Terraform" "where terraform"

:: -------- Docker Hello World --------
echo Running Docker hello-world test...
docker run hello-world >nul 2>&1
if %errorlevel% neq 0 (
    echo !YELLOW!⚠️  Docker test failed — ensure service is running!RESET!
    set "summary=!summary!Docker test: ⚠️ Failed (check service)^|"
) else (
    echo !GREEN!✅ Docker Working!RESET!
    set "summary=!summary!Docker test: ✅ Passed^|"
)

:: -------- Git Global User --------
echo Checking Git global user...
for /f "delims=" %%u in ('git config --global user.name 2^>nul') do set "gitUser=%%u"
for /f "delims=" %%e in ('git config --global user.email 2^>nul') do set "gitEmail=%%e"
if defined gitUser (
    echo !GREEN!✅ Git user.name: !gitUser!!RESET!
    echo !GREEN!✅ Git user.email: !gitEmail!!RESET!
    set "summary=!summary!Git user: ✅ !gitUser!^|"
) else (
    echo !RED!❌ Git global user not configured!RESET!
    set "summary=!summary!Git user: ❌ Missing^|"
)

:: -------- GitHub CLI --------
echo Checking GitHub CLI login...
gh auth status >nul 2>&1
if %errorlevel% neq 0 (
    echo !RED!❌ GitHub CLI not logged in or not installed!RESET!
    set "summary=!summary!GitHub CLI: ❌ Not logged in^|"
) else (
    echo !GREEN!✅ GitHub CLI logged in!RESET!
    set "summary=!summary!GitHub CLI: ✅ Logged in^|"
)

:: -------- Optional Tools --------
call :checkTool "Python" "where python"
call :checkTool "Vagrant" "where vagrant"
call :checkTool "VirtualBox" "where VBoxManage"
call :checkTool "Nexus CLI" "where nexus"

:: -------- Summary --------
echo.
echo =====================================================
echo                ENVIRONMENT SUMMARY
echo =====================================================
for %%s in (!summary!) do echo %%s
echo =====================================================
pause
exit /b

:: -------- Function Definition --------
:checkTool
set "toolName=%~1"
set "toolCmd=%~2"
echo Checking %toolName%...
%toolCmd% >nul 2>&1
if %errorlevel% neq 0 (
    echo !RED!❌ %toolName% NOT found!RESET!
    set "summary=!summary!%toolName%: ❌ Missing^|"
) else (
    echo !GREEN!✅ %toolName% Installed!RESET!
    set "summary=!summary!%toolName%: ✅ Installed^|"
)
exit /b