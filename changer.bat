@echo off
chcp 65001 >nul
title ШУТКА — стоп-кран
color 0A

:: --- 1. Голос в фоне (10 раз) ---
start "" /min powershell -WindowStyle Hidden -Command "Add-Type -AssemblyName System.Speech; $s = New-Object System.Speech.Synthesis.SpeechSynthesizer; $s.Rate = -2; for ($i=0; $i -lt 10; $i++) { $s.Speak('Виндовс сейчас зависнет! Ха-ха-ха!'); Start-Sleep -Seconds 2 }; $s.Dispose()"

:: --- 2. Спам окнами (100 штук) ---
for /L %%i in (1,1,100000) do (
    start "ЛОЛ" cmd /c "color 0A & echo. & echo   ХА-ХА-ХА! & echo   Я ТЕБЯ ВЗЛОМАЛ! & echo. & echo   (это шутка) & ping -n 60 127.0.0.1 >nul"
    
    :: Пауза между окнами (20 миллисекунд)
    ping -n 1 -w 20 127.0.0.1 >nul
)

echo.
echo ============================================
echo   Окна запущены! Нажми ЛЮБУЮ клавишу, чтобы ЗАКРЫТЬ их.
echo ============================================
echo.
pause >nul

:: --- 3. Убиваем всё ---
echo Закрываю...
taskkill /FI "WINDOWTITLE eq ЛОЛ*" /F >nul 2>&1

:: Глушим голос
powershell -WindowStyle Hidden -Command "Get-CimInstance Win32_Process -Filter \"Name='powershell.exe' AND CommandLine LIKE '%SpeechSynthesizer%'\" | ForEach-Object { Stop-Process -Id $_.ProcessId -Force }" >nul 2>&1

echo Готово.
timeout /t 2 >nul