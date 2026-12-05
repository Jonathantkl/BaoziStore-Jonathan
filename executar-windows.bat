@echo off
chcp 65001 > nul
where mvn > nul 2>&1
if errorlevel 1 (
  echo Maven nao foi encontrado. Instale o Apache Maven e adicione-o ao PATH.
  pause
  exit /b 1
)
where java > nul 2>&1
if errorlevel 1 (
  echo Java nao foi encontrado. Instale o JDK 17 ou superior e adicione-o ao PATH.
  pause
  exit /b 1
)
echo Iniciando Baozi Store API...
mvn spring-boot:run
pause
