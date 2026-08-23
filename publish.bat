@echo off
if "%~1"=="" (set MSG=update site) else (set MSG=%*)
quarto publish gh-pages --no-prompt
git add .
git commit -m "%MSG%"
git push