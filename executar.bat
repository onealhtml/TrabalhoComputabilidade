@echo off
rem Roda o simulador com um duplo clique (Windows): compila o nucleo em C se
rem ainda nao estiver compilado, instala o Flask num ambiente proprio (.venv),
rem sobe o servidor e abre o navegador. Para parar: feche esta janela.
cd /d "%~dp0"

where python >nul 2>nul
if errorlevel 1 (
    echo Python nao encontrado. Instale o Python 3 em https://www.python.org
    echo e marque a opcao "Add python.exe to PATH" durante a instalacao.
    pause
    exit /b 1
)

if not exist build\TrabalhoComputabilidade.exe if not exist cmake-build-debug\TrabalhoComputabilidade.exe (
    where gcc >nul 2>nul
    if errorlevel 1 (
        echo Nucleo em C nao compilado e gcc nao encontrado.
        echo Compile com o CMake ou o CLion, como explica o README.md.
        pause
        exit /b 1
    )
    echo Compilando o nucleo em C...
    if not exist build mkdir build
    gcc -std=c11 -O2 -o build\TrabalhoComputabilidade.exe src\*.c
)

if not exist .venv (
    echo Criando o ambiente Python .venv...
    python -m venv .venv
)
.venv\Scripts\python -m pip install -q -r requirements.txt

start "" cmd /c "timeout /t 2 >nul & start http://127.0.0.1:5000"
.venv\Scripts\python servidor\app.py
pause
