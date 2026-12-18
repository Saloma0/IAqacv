@echo off
chcp 65001 >nul
setlocal EnableExtensions EnableDelayedExpansion
title IAqacv V4.1 - Inteligencia Artificial
color 0A
mode con: cols=95 lines=35

:: ==========================================
:: INICIALIZAR PASTA E ARQUIVOS
:: ==========================================

if not exist "cerebro" md "cerebro"

if not exist "cerebro\respostas.txt" call :criar_respostas
for %%Z in ("cerebro\respostas.txt") do if %%~zZ EQU 0 call :criar_respostas

for %%F in (conhecimentos memoria sinonimos historico desconhecidos personalidade) do (
    if not exist "cerebro\%%F.txt" type nul > "cerebro\%%F.txt"
)

if not exist "cerebro\personalidade.txt" call :criar_personalidade
for %%Z in ("cerebro\personalidade.txt") do if %%~zZ EQU 0 call :criar_personalidade

if not exist "cerebro\sinonimos.txt" call :criar_sinonimos
for %%Z in ("cerebro\sinonimos.txt") do if %%~zZ EQU 0 call :criar_sinonimos

goto menu

:: ==========================================
:: CRIAR BANCO INICIAL DE RESPOSTAS
:: ==========================================
:criar_respostas
>"cerebro\respostas.txt" echo(oi^|Ola! Tudo bem? Eu sou a IAqacv!
>>"cerebro\respostas.txt" echo(ola^|Ola! Como voce esta?
>>"cerebro\respostas.txt" echo(bom dia^|Bom dia! Espero que seu dia seja otimo!
>>"cerebro\respostas.txt" echo(boa tarde^|Boa tarde! Como esta seu dia?
>>"cerebro\respostas.txt" echo(boa noite^|Boa noite! Como posso ajudar?
>>"cerebro\respostas.txt" echo(tudo bem^|Estou bem! E voce?
>>"cerebro\respostas.txt" echo(tudo bem?^|Estou bem! E voce?
>>"cerebro\respostas.txt" echo(como voce esta^|Estou muito bem! Obrigada por perguntar.
>>"cerebro\respostas.txt" echo(qual seu nome^|Meu nome e IAqacv!
>>"cerebro\respostas.txt" echo(quem e voce^|Sou a IAqacv, uma inteligencia artificial que aprende com voce.
>>"cerebro\respostas.txt" echo(o que voce faz^|Eu converso, guardo conhecimentos e aprendo com voce.
>>"cerebro\respostas.txt" echo(voce aprende^|Sim! Posso guardar perguntas e respostas que voce me ensinar.
>>"cerebro\respostas.txt" echo(obrigado^|Por nada! Estou aqui para ajudar.
>>"cerebro\respostas.txt" echo(obrigada^|Por nada! Estou aqui para ajudar.
>>"cerebro\respostas.txt" echo(tchau^|Ate mais! Volte sempre.
>>"cerebro\respostas.txt" echo(kkk^|KKKKKK! Voce e engracado.
>>"cerebro\respostas.txt" echo(haha^|KKKK! Que legal!
>>"cerebro\respostas.txt" echo(/sobre^|Sou a IAqacv V4.1. Funciono offline e salvo o que aprendo em arquivos TXT.
exit /b

:criar_personalidade
>"cerebro\personalidade.txt" echo(Nome=IAqacv
>>"cerebro\personalidade.txt" echo(Versao=4.1
>>"cerebro\personalidade.txt" echo(Modo=Offline
>>"cerebro\personalidade.txt" echo(Objetivo=Conversar e aprender
exit /b

:criar_sinonimos
>"cerebro\sinonimos.txt" echo(como voce ta^|como voce esta
>>"cerebro\sinonimos.txt" echo(como vc ta^|como voce esta
>>"cerebro\sinonimos.txt" echo(como vai^|como voce esta
>>"cerebro\sinonimos.txt" echo(tudo certo^|tudo bem
>>"cerebro\sinonimos.txt" echo(oii^|oi
>>"cerebro\sinonimos.txt" echo(oiii^|oi
>>"cerebro\sinonimos.txt" echo(eai^|oi
>>"cerebro\sinonimos.txt" echo(e ai^|oi
>>"cerebro\sinonimos.txt" echo(fala^|oi
>>"cerebro\sinonimos.txt" echo(salve^|oi
>>"cerebro\sinonimos.txt" echo(bom diaa^|bom dia
exit /b

:: ==========================================
:: MENU PRINCIPAL
:: ==========================================
:menu
cls
echo.
echo ===========================================================
echo.
echo                    IAqacv V4.1
echo              SISTEMA DE INTELIGENCIA
echo.
echo ===========================================================
echo.
echo   [1] Conversar
echo   [2] Ensinar conhecimento
echo   [3] Ensinar sinonimos
echo   [4] Corrigir resposta
echo   [5] Consultar memoria
echo   [6] Ver cerebro
echo   [7] Ver historico
echo   [8] Sair
echo.
echo ===========================================================
set "opcao="
set /p "opcao=Escolha: "
if "!opcao!"=="1" goto conversar
if "!opcao!"=="2" goto ensinar
if "!opcao!"=="3" goto sinonimo
if "!opcao!"=="4" goto corrigir
if "!opcao!"=="5" goto memoria
if "!opcao!"=="6" goto ver_cerebro
if "!opcao!"=="7" goto historico
if "!opcao!"=="8" goto sair
goto menu

:: ==========================================
:: CONVERSA
:: ==========================================
:conversar
cls
echo.
echo IAqacv: Ola! Que bom conversar novamente.
echo Digite /menu para voltar ou /sair para fechar.
echo.

:chat
set "pergunta="
set "resposta="
set "chave="
set /p "pergunta=Voce: "
if /i "!pergunta!"=="/menu" goto menu
if /i "!pergunta!"=="/sair" goto sair
if /i "!pergunta!"=="/corrigir" goto corrigir
if "!pergunta!"=="" goto chat

echo Voce: !pergunta!>>"cerebro\historico.txt"
call :normalizar

:: Guardar nome antes de procurar respostas
if /i "!chave:~0,11!"=="meu nome e " goto guardar_nome

:: Aplicar sinonimo; a frase principal tambem e normalizada
for /f "usebackq tokens=1,* delims=|" %%A in ("cerebro\sinonimos.txt") do (
    if /i "!chave!"=="%%A" set "chave=%%B"
)

:: Conhecimentos aprendidos tem prioridade sobre respostas prontas
call :buscar "cerebro\conhecimentos.txt"
if not defined resposta call :buscar "cerebro\respostas.txt"
if not defined resposta call :dinamica

if defined resposta (
    echo.
    echo IAqacv: !resposta!
    echo IAqacv: !resposta!>>"cerebro\historico.txt"
    echo.
    goto chat
)

echo.
echo IAqacv: Ainda nao conheco essa frase.
echo IAqacv: O que devo responder quando voce disser isso?
echo.
echo !pergunta!>>"cerebro\desconhecidos.txt"
set "resposta="
set /p "resposta=Ensine uma resposta (ENTER para ignorar): "
if not defined resposta (
    echo IAqacv: Tudo bem, nao salvei uma resposta.
    echo.
    goto chat
)
>>"cerebro\conhecimentos.txt" echo(!chave!^|!resposta!
echo IAqacv: Aprendi e salvei no meu cerebro!
echo.
goto chat

:guardar_nome
set "nome=!chave:~11!"
if not defined nome goto chat
>>"cerebro\memoria.txt" echo(nome^|!nome!
echo.
echo IAqacv: Prazer em conhecer voce, !nome!!
echo IAqacv: Guardei seu nome na memoria.
echo.
goto chat

:: ==========================================
:: NORMALIZAR PERGUNTA
:: Remove pontuacao comum e espacos repetidos
:: ==========================================
:normalizar
set "chave=!pergunta!"
for %%P in ("?" "." "," ";" ":") do set "chave=!chave:%%~P=!"
:normalizar_espacos
if not "!chave:  =!"=="!chave!" (
    set "chave=!chave:  = !"
    goto normalizar_espacos
)
exit /b

:: ==========================================
:: BUSCAR CHAVE EXATA EM UM ARQUIVO
:: A ultima resposta cadastrada para a chave vence
:: ==========================================
:buscar
for /f "usebackq tokens=1,* delims=|" %%A in ("%~1") do (
    if /i "!chave!"=="%%A" set "resposta=%%B"
)
exit /b

:: ==========================================
:: RESPOSTAS DINAMICAS E MEMORIA
:: ==========================================
:dinamica
if /i "!chave!"=="qual meu nome" goto responder_nome
if /i "!chave!"=="quem sou eu" goto responder_nome
if /i "!chave!"=="qual seu nome" set "resposta=Meu nome e IAqacv!"
if /i "!chave!"=="quem e voce" set "resposta=Sou a IAqacv, sua companheira de conversa offline."
exit /b

:responder_nome
set "nome="
for /f "usebackq tokens=1,* delims=|" %%A in ("cerebro\memoria.txt") do (
    if /i "%%A"=="nome" set "nome=%%B"
)
if defined nome (set "resposta=Voce me disse que seu nome e !nome!!") else (set "resposta=Ainda nao sei seu nome. Diga: meu nome e [nome].")
exit /b

:: ==========================================
:: ENSINAR CONHECIMENTO
:: ==========================================
:ensinar
cls
echo.
echo ==========================================
echo          ENSINAR CONHECIMENTO
echo ==========================================
echo.
set "pergunta="
set "resposta="
set /p "pergunta=Pergunta: "
if not defined pergunta goto menu
call :normalizar_ensino
set /p "resposta=Resposta: "
if not defined resposta goto menu
>>"cerebro\conhecimentos.txt" echo(!chave!^|!resposta!
echo.
echo IAqacv: Conhecimento salvo! Ele tera prioridade.
pause
goto menu

:normalizar_ensino
set "chave=!pergunta!"
for %%P in ("?" "." "," ";" ":") do set "chave=!chave:%%~P=!"
exit /b

:: ==========================================
:: ENSINAR SINONIMOS
:: ==========================================
:sinonimo
cls
echo.
echo ==========================================
echo             ENSINAR SINONIMOS
echo ==========================================
echo Exemplo: "como voce ta" equivale a "como voce esta".
echo.
set "alternativa="
set "principal="
set /p "alternativa=Frase alternativa: "
if not defined alternativa goto menu
set /p "principal=Frase principal: "
if not defined principal goto menu
set "pergunta=!alternativa!"
call :normalizar_ensino
set "alternativa_normalizada=!chave!"
set "pergunta=!principal!"
call :normalizar_ensino
>>"cerebro\sinonimos.txt" echo(!alternativa_normalizada!^|!chave!
echo.
echo IAqacv: Sinonimo salvo!
pause
goto menu

:: ==========================================
:: CORRIGIR RESPOSTA
:: ==========================================
:corrigir
cls
echo.
echo ==========================================
echo              CORRIGIR RESPOSTA
echo ==========================================
echo.
set "pergunta="
set "nova="
set /p "pergunta=Qual pergunta deseja corrigir? "
if not defined pergunta goto menu
call :normalizar_ensino
set /p "nova=Qual e a resposta correta? "
if not defined nova goto menu
>>"cerebro\conhecimentos.txt" echo(!chave!^|!nova!
echo.
echo IAqacv: Correcao salva e tera prioridade sobre respostas antigas.
pause
goto menu

:: ==========================================
:: CONSULTAR MEMORIA
:: ==========================================
:memoria
cls
echo.
echo ==========================================
echo                MINHA MEMORIA
echo ==========================================
echo.
type "cerebro\memoria.txt"
echo.
pause
goto menu

:: ==========================================
:: VER CEREBRO
:: ==========================================
:ver_cerebro
cls
echo.
echo ==========================================
echo                 MEU CEREBRO
echo ==========================================
echo.
echo --- RESPOSTAS PRONTAS ---
type "cerebro\respostas.txt"
echo.
echo --- CONHECIMENTOS APRENDIDOS ---
type "cerebro\conhecimentos.txt"
echo.
echo --- SINONIMOS ---
type "cerebro\sinonimos.txt"
echo.
echo --- PERSONALIDADE ---
type "cerebro\personalidade.txt"
echo.
pause
goto menu

:: ==========================================
:: HISTORICO
:: ==========================================
:historico
cls
echo.
echo ==========================================
echo                 HISTORICO
echo ==========================================
echo.
type "cerebro\historico.txt"
echo.
pause
goto menu

:: ==========================================
:: SAIR
:: ==========================================
:sair
cls
echo.
echo IAqacv: Ate logo!
echo IAqacv: Todo meu conhecimento continua salvo.
echo.
pause
exit /b
