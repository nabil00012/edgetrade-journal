@echo off
echo ========================================
echo    EdgeTrade Journal - Setup Script
echo ========================================
echo.

echo [1/3] Installing dependencies...
npm install
if %errorlevel% neq 0 (
    echo ERROR: npm install failed. Make sure Node.js is installed.
    pause
    exit /b 1
)

echo.
echo [2/3] Creating .env file...
if not exist .env (
    copy .env.example .env
    echo .env file created! Open it and add your Supabase credentials.
) else (
    echo .env already exists, skipping.
)

echo.
echo [3/3] Starting development server...
echo.
echo ========================================
echo  Open your browser at: http://localhost:5173
echo ========================================
echo.
npm run dev
