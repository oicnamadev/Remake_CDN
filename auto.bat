@echo off
cd /d "%~dp0"

:loop
git status --porcelain > temp.txt
for %%A in (temp.txt) do if %%~zA gtr 0 (
    del temp.txt
    git add .
    git commit -m "Atualizacao automatica"
    git push
)
if exist temp.txt del temp.txt
timeout /t 30 /nobreak > nul
goto loop