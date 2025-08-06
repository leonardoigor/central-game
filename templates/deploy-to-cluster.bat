@echo off
setlocal

:: Configurações
set REMOTE_USER=igor
set REMOTE_HOST=192.168.1.16
set REMOTE_PATH=/home/igor/deployments

:: Verifica o arquivo passado
if "%~1"=="" (
    echo Uso: %~nx0 arquivo.yml
    exit /b 1
)

set FILE=%~1
set FILENAME=%~nx1

:: Envia o arquivo para o servidor
echo Enviando %FILENAME% para o servidor...
scp "%FILE%" %REMOTE_USER%@%REMOTE_HOST%:%REMOTE_PATH%/

:: Aplica via SSH
echo Aplicando no cluster remotamente...
ssh %REMOTE_USER%@%REMOTE_HOST% "KUBECONFIG=/home/igor/.kube/config kubectl apply -f %REMOTE_PATH%/%FILENAME%"

endlocal

