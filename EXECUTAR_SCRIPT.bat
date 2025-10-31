@echo off
echo ========================================
echo    EXECUTANDO SCRIPT DO BANCO DE DADOS
echo ========================================
echo.

echo Conectando ao PostgreSQL...
echo Usuario: postgres
echo Senha: manager
echo Banco: postgres
echo.

psql -h localhost -p 5432 -U postgres -d postgres -f script_banco.sql

echo.
echo ========================================
echo    SCRIPT EXECUTADO COM SUCESSO!
echo ========================================
echo.
echo Agora voce pode executar o sistema.
echo.
pause
