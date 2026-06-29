*** Settings ***
Library    Browser
Resource   ../variables.robot
Resource   common_keywords.robot

*** Keywords ***
Navegar Para Físico
    Navegar Para Seção    fisico    .page-container

Clicar Aba IMC
    Click    .aba:has-text("IMC")
    Wait For Elements State    .imc-form-card    visible    ${TIMEOUT}

Clicar Aba Atividade
    Click    .aba:has-text("Minha Atividade")
    Wait For Elements State    .atividade-header    visible    ${TIMEOUT}

Clicar Aba Dispositivo
    Click    .aba:has-text("Dispositivo")
    Wait For Elements State    .dispositivo-header    visible    ${TIMEOUT}

Clicar Aba Conteúdos
    Click    .aba:has-text("Conteúdos")
    Wait For Elements State    .conteudos-grid    visible    ${TIMEOUT}

Calcular IMC
    [Arguments]    ${peso}    ${altura}
    Clicar Aba IMC
    Fill Text    input[placeholder="Ex: 70"]        ${peso}
    Fill Text    input[placeholder="Ex: 1.75"]      ${altura}
    Click    .btn-calcular
    Wait For Elements State    .imc-resultado    visible    ${TIMEOUT}

Verificar Resultado IMC Exibido
    Wait For Elements State    .imc-numero         visible    ${TIMEOUT}
    Wait For Elements State    .imc-classificacao  visible    ${TIMEOUT}

Registrar Atividade
    [Arguments]    ${tipo}    ${duracao}    ${calorias}
    Clicar Aba Atividade
    ${form_aberto}=    Run Keyword And Return Status
    ...    Wait For Elements State    .form-atividade    visible    1s
    IF    not ${form_aberto}
        Click    .btn-add
    END
    Wait For Elements State    .form-atividade    visible    ${TIMEOUT}
    Select Options By    .form-atividade select    label    ${tipo}
    Fill Text    input[placeholder="Ex: 30"]     ${duracao}
    Fill Text    input[placeholder="Ex: 250"]    ${calorias}
    Click    .form-atividade .btn-salvar
    Wait For Load State    networkidle

Verificar Atividade Na Lista
    [Arguments]    ${tipo}
    Wait For Elements State    .atividade-card >> nth=0    visible    ${TIMEOUT}
    Get Text    .atividade-card >> nth=0    contains    ${tipo}

# ─── BDD Steps ────────────────────────────────────────────────────────────────

o usuário acessa o módulo Físico
    Navegar Para Físico

a página Físico carrega com as abas
    Wait For Elements State    .abas    visible    ${TIMEOUT}
    ${abas}=    Get Element Count    .aba
    Should Be True    ${abas} >= 3

o usuário acessa a aba IMC
    Clicar Aba IMC

o usuário calcula o IMC com peso "${peso}" e altura "${altura}"
    Calcular IMC    ${peso}    ${altura}

o resultado do IMC é exibido com classificação
    Verificar Resultado IMC Exibido

a barra colorida de IMC é exibida
    Wait For Elements State    .imc-barra-wrapper    visible    ${TIMEOUT}

o usuário acessa a aba Minha Atividade
    Clicar Aba Atividade

o formulário de atividade é aberto ao clicar em Registrar
    Click    .btn-add
    Wait For Elements State    .form-atividade    visible    ${TIMEOUT}

o usuário preenche e salva uma atividade "${tipo}" de "${duracao}" min
    Registrar Atividade    ${tipo}    ${duracao}    200

a atividade "${tipo}" aparece na lista de atividades
    Verificar Atividade Na Lista    ${tipo}

o usuário acessa a aba Dispositivo
    Clicar Aba Dispositivo

os cards de dispositivos são exibidos
    Wait For Elements State    .dispositivos-grid    visible    ${TIMEOUT}
    ${cards}=    Get Element Count    .dispositivo-card
    Should Be True    ${cards} >= 2

o botão Autorizar Google Fit é exibido quando desconectado
    Wait For Elements State    .btn-dispositivo.google    visible    ${TIMEOUT}
