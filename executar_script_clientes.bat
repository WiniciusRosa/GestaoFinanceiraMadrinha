@echo off
echo Criando tabela CLIENTES no PostgreSQL...
echo.

REM Executar o script SQL
psql -h localhost -U postgres -d postgres -f criar_tabela_clientes.sql

echo.
echo Script executado! Pressione qualquer tecla para continuar...
pause > nul
