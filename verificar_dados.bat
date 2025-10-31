@echo off
echo Verificando dados na tabela CLIENTES...
echo.

REM Executar o script SQL
psql -h localhost -U postgres -d postgres -f verificar_dados.sql

echo.
echo Verificação concluída! Pressione qualquer tecla para continuar...
pause > nul
