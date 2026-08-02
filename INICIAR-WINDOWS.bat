@echo off
setlocal
title Miarca - Iniciar tienda
cd /d "%~dp0"

where node >nul 2>nul
if errorlevel 1 (
  echo.
  echo ERROR: Node.js no esta instalado.
  echo Descarga Node.js 22 o superior desde https://nodejs.org/
  echo.
  pause
  exit /b 1
)

if not exist ".dev.vars" if exist ".dev.vars.example" copy /y ".dev.vars.example" ".dev.vars" >nul

if not exist "node_modules" (
  echo Instalando componentes por primera vez...
  call npm install
  if errorlevel 1 (
    echo No se pudieron instalar los componentes.
    pause
    exit /b 1
  )
)

echo.
echo La tienda se iniciara. Abre en tu navegador la direccion que aparezca.
echo Para detenerla, presiona Ctrl+C.
echo.
call npm run dev
pause
