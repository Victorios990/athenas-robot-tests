*** Settings ***
Documentation       Suite de testes para o módulo Físico.
...                 Cobre: abas (Conteúdos, IMC, Minha Atividade, Dispositivo), calculadora de IMC, registro de atividades e integração Google Fit.

Library             Browser
Resource            ../resources/variables.robot
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/keywords/fisico_keywords.robot

Suite Setup         Suite Setup Físico
Suite Teardown      Close Browser

*** Keywords ***
Suite Setup Físico
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Preencher Credenciais    ${ADMIN_EMAIL}    ${ADMIN_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

*** Test Cases ***

CT-051 - Acessar Módulo Físico
    [Documentation]    Verifica que a página Físico carrega corretamente com suas abas.
    [Tags]    fisico    smoke
    Given o usuário acessa o módulo Físico
    Then a página Físico carrega com as abas

CT-052 - Aba Conteúdos Exibe Cards
    [Documentation]    Verifica que a aba "Conteúdos" exibe cards informativos.
    [Tags]    fisico    smoke
    Given o usuário acessa o módulo Físico
    When o usuário acessa a aba de Conteúdos
    Then os cards de conteúdo são exibidos

CT-053 - Aba IMC Carrega Calculadora
    [Documentation]    Verifica que a aba "IMC & Dicas" exibe o formulário de cálculo.
    [Tags]    fisico    smoke
    Given o usuário acessa o módulo Físico
    When o usuário acessa a aba IMC
    Then o formulário de calculadora IMC é exibido

CT-054 - Calcular IMC Peso Normal
    [Documentation]    Verifica cálculo de IMC e exibição de resultado para faixa de peso normal.
    [Tags]    fisico    regressao
    Given o usuário acessa o módulo Físico
    When o usuário calcula o IMC com peso "70" e altura "1.75"
    Then o resultado do IMC é exibido com classificação
    And a barra colorida de IMC é exibida

CT-055 - Calcular IMC Sobrepeso
    [Documentation]    Verifica cálculo de IMC para faixa de sobrepeso (IMC ~27).
    [Tags]    fisico    regressao
    Given o usuário acessa o módulo Físico
    When o usuário calcula o IMC com peso "80" e altura "1.72"
    Then o resultado do IMC é exibido com classificação

CT-056 - Tabela de Classificação IMC Exibida
    [Documentation]    Verifica que a tabela com faixas de classificação está presente.
    [Tags]    fisico    visualizacao
    Given o usuário acessa o módulo Físico
    When o usuário acessa a aba IMC
    Then a tabela de classificação IMC é exibida

CT-057 - Aba Minha Atividade Carrega
    [Documentation]    Verifica que a aba "Minha Atividade" carrega com o botão de registro.
    [Tags]    fisico    smoke
    Given o usuário acessa o módulo Físico
    When o usuário acessa a aba Minha Atividade
    Then o formulário de atividade é aberto ao clicar em Registrar

CT-058 - Registrar Atividade Física
    [Documentation]    Verifica o fluxo completo de registro de uma atividade física manual.
    [Tags]    fisico    regressao    crud
    Given o usuário acessa o módulo Físico
    When o usuário preenche e salva uma atividade "Caminhada" de "30" min
    Then a atividade "Caminhada" aparece na lista de atividades

CT-059 - Aba Dispositivo Exibe Cards
    [Documentation]    Verifica que a aba "Dispositivo" exibe os cards de integração.
    [Tags]    fisico    smoke
    Given o usuário acessa o módulo Físico
    When o usuário acessa a aba Dispositivo
    Then os cards de dispositivos são exibidos

CT-060 - Botão Google Fit Visível Quando Desconectado
    [Documentation]    Verifica que o botão "Autorizar Google Fit" está visível quando não há conexão OAuth2.
    [Tags]    fisico    seguranca
    Given o usuário acessa o módulo Físico
    When o usuário acessa a aba Dispositivo
    Then o botão Autorizar Google Fit é exibido quando desconectado

*** Keywords ***
o usuário acessa a aba de Conteúdos
    Clicar Aba Conteúdos

os cards de conteúdo são exibidos
    Wait For Elements State    .conteudo-card >> nth=0    visible    ${TIMEOUT}
    ${qtd}=    Get Element Count    .conteudo-card
    Should Be True    ${qtd} >= 1

o formulário de calculadora IMC é exibido
    Wait For Elements State    .imc-form-card    visible    ${TIMEOUT}
    Wait For Elements State    .btn-calcular     visible    ${TIMEOUT}

a tabela de classificação IMC é exibida
    Wait For Elements State    .tabela-classificacao    visible    ${TIMEOUT}
    ${linhas}=    Get Element Count    .classif-row
    Should Be True    ${linhas} >= 4
