@echo off
chcp 65001 >nul
title Premium Subscriptions
cd /d "%~dp0"

echo.
echo  ========================================
echo   بريميوم سبس - تشغيل النظام الكامل
echo  ========================================
echo.

where npm >nul 2>&1
if errorlevel 1 (
  echo npm غير مثبت. ثبّت Node.js من https://nodejs.org
  echo أو افتح index.html للمعاينة الثابتة فقط.
  if exist "index.html" start "" "%~dp0index.html"
  pause
  exit /b 1
)

if not exist "node_modules\" (
  echo تثبيت الحزم...
  call npm install
)

echo تجهيز قاعدة البيانات و Prisma...
call node_modules\.bin\prisma.cmd generate
call node_modules\.bin\prisma.cmd db push --accept-data-loss
call node_modules\.bin\tsx.cmd prisma\seed.ts
if exist ".next" rmdir /s /q ".next"

echo.
echo  الموقع: http://localhost:3000
echo  مدير:   http://localhost:3000/admin/login
echo  admin@store.local / Admin123!
echo.
start "" "http://localhost:3000"
call npm run dev
pause
