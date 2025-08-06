@echo off
setlocal

:: Configurações
set REMOTE_USER=igor
set REMOTE_HOST=192.168.1.16
set REMOTE_PATH=/home/igor/deployments



set FILE=%~1
set FILENAME=palworld-deployment.yaml

:: Envia o arquivo para o servidor
echo Enviando %FILENAME% para o servidor...
scp "%FILE%" %REMOTE_USER%@%REMOTE_HOST%:%REMOTE_PATH%/

:: Aplica via SSH
echo Aplicando no cluster remotamente...
ssh %REMOTE_USER%@%REMOTE_HOST% "KUBECONFIG=/home/igor/.kube/config kubectl rollout restart deployment palworld-server"

endlocal

