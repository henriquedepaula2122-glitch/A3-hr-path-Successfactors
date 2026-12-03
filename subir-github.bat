@echo off
chcp 65001 >nul
REM Sobe esta pasta (projeto-a3) para o GitHub. Rode dentro da pasta projeto-a3: subir-github.bat
where git >nul 2>nul || (echo Git nao encontrado. Instale em git-scm.com e rode de novo. & exit /b 1)
set /p USUARIO=Seu usuario do GitHub: 
set REPO=a3-hr-path-successfactors
if not exist .gitignore (echo bin/> .gitignore)
if not exist .git git init
git add .
git commit -m "Projeto A3 - HR Path SuccessFactors"
git branch -M main
git remote remove origin >nul 2>nul
git remote add origin https://github.com/%USUARIO%/%REPO%.git
git push -u origin main
echo.
echo Pronto. Link da tela principal:
echo https://github.com/%USUARIO%/%REPO%/blob/main/02-tela-principal/TelaPrincipal.java
