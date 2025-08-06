@echo off
REM Loop para todos os arquivos .yml na mesma pasta
for %%f in (*.yml,*.yaml) do (
    echo Executando deploy-to-cluster.bat %%f
    deploy-to-cluster.bat %%f
)

