@echo off
cd /d "%~dp0"

:loop
git status --porcelain > temp.txt
for %%A in (temp.txt) do if %%~zA gtr 0 (
    del temp.txt
    git add .
    git commit -m "Atualizacao automatica"
)
if exist temp.txt del temp.txt

git status -sb | findstr "ahead" > nul
if %errorlevel% equ 0 (
    git push
)

timeout /t 30 /nobreak > nul
goto loop