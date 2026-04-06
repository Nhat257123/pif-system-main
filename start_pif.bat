@echo off
setlocal enabledelayedexpansion
cd /d "%~dp0"
title PIF SYSTEM - AUTO SETUP & START

echo.
echo ======================================================
echo          PIF SYSTEM - TU DONG CAI DAT ^& KHOI CHAY
echo ======================================================
echo.

:: 1. Check Python
python --version >nul 2>&1
if %errorlevel% neq 0 (
    echo [LOI] Khong tim thay Python! 
    echo Vui long cai dat Python 3.10 tro len tai: https://www.python.org/downloads/
    echo LUU Y: Nho tich chon "Add Python to PATH" khi cai dat.
    pause
    exit /b 1
)

:: 2. Create Virtual Environment if not exists
if not exist ".venv" (
    echo [1/3] Dang tao moi truong ao (.venv)... Lan dau se hoi lau xiu...
    python -m venv .venv
    if %errorlevel% neq 0 (
        echo [LOI] Khong the tao moi truong ao.
        pause
        exit /b 1
    )
)

:: 3. Install/Update Requirements
echo [2/3] Dang kiem tra ^& cap nhat thu vien...
call .venv\Scripts\activate
python -m pip install --upgrade pip --quiet
python -m pip install -r requirements.txt --quiet
if %errorlevel% neq 0 (
    echo [LOI] Khong the cai dat thu vien. Kiem tra ket noi mang!
    pause
    exit /b 1
)

:: 4. Get Local IP for sharing
for /f "delims=[] tokens=2" %%a in ('ping -4 -n 1 %computername% ^| findstr [') do set MY_IP= %%a

echo [3/3] San sang! Dang khoi dong ung dung...
echo.
echo ======================================================
echo  1. Truy cap tai may nay : http://localhost:8501
if not "%MY_IP%"=="" (
    echo  2. Truy cap tu may khac: http://%MY_IP%:8501
)
echo ======================================================
echo.
echo Nhan Ctrl+C de dung ung dung.
echo.

:: 5. Run App
streamlit run app.py --server.port 8501 --server.address 0.0.0.0
if %errorlevel% neq 0 (
    echo.
    echo [LOI] Ung dung bi dung. Kiem tra thong bao loi ben tren.
    pause
)

deactivate
