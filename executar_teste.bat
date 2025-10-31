@echo off
echo Inserindo clientes de teste...
echo.

REM Executar o script SQL
psql -h localhost -U postgres -d postgres -f teste_clientes.sql

echo.
echo Teste concluído! Pressione qualquer tecla para continuar...
pause > nul
