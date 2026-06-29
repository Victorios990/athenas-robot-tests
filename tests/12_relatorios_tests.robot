*** Settings ***
Documentation       Suite de testes para o módulo de Relatórios (somente ADMIN).
...                 Cobre: acesso, 6 cards consolidados (Usuários, PDIs, Cursos, Feedbacks, Equilíbrio, Suporte), botão atualizar.

Library             Browser
Resource            ../resources/variables.robot
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/keywords/relatorios_keywords.robot

Suite Setup         Suite Setup Relatórios
Suite Teardown      Close Browser

*** Keywords ***
Suite Setup Relatórios
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Preencher Credenciais    ${ADMIN_EMAIL}    ${ADMIN_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

*** Test Cases ***

CT-086 - Acessar Módulo de Relatórios como Admin
    [Documentation]    Verifica que o ADMIN acessa a rota /dashboard/relatorios sem erro.
    [Tags]    relatorios    smoke    admin
    Given o administrador acessa o módulo de Relatórios
    Then a página de Relatórios carrega com os 6 cards consolidados

CT-087 - Card de Usuários Exibe Dados
    [Documentation]    Verifica que o card de Usuários exibe total, ativos e pendentes.
    [Tags]    relatorios    regressao    admin
    Given o administrador acessa o módulo de Relatórios
    Then o card de Usuários exibe total com ativos e pendentes

CT-088 - Card de PDIs Exibe Barras de Status
    [Documentation]    Verifica que o card de PDIs exibe total e barras por status (A Fazer, Em Andamento, Concluídos).
    [Tags]    relatorios    regressao    admin
    Given o administrador acessa o módulo de Relatórios
    Then o card de PDIs exibe total e barras por status

CT-089 - Card de Cursos Exibe Progresso Médio
    [Documentation]    Verifica que o card de Cursos exibe iniciados, progresso médio e concluídos.
    [Tags]    relatorios    regressao    admin
    Given o administrador acessa o módulo de Relatórios
    Then o card de Cursos exibe progresso médio

CT-090 - Card de Feedbacks Exibe Total e Contagem do Mês
    [Documentation]    Verifica que o card de Feedbacks exibe total, positivos, construtivos e este mês.
    [Tags]    relatorios    regressao    admin
    Given o administrador acessa o módulo de Relatórios
    Then o card de Feedbacks exibe total e contagem do mês

CT-091 - Card Roda da Vida Exibe Média Geral
    [Documentation]    Verifica que o card de Equilíbrio exibe a média geral dos últimos 30 dias.
    [Tags]    relatorios    regressao    admin
    Given o administrador acessa o módulo de Relatórios
    Then o card de Roda da Vida exibe média geral

CT-092 - Card de Suporte Exibe Abertos e Resolvidos
    [Documentation]    Verifica que o card de Suporte exibe total de tickets, abertos e resolvidos.
    [Tags]    relatorios    regressao    admin
    Given o administrador acessa o módulo de Relatórios
    Then o card de Suporte exibe tickets abertos e resolvidos

CT-093 - Botão Atualizar Recarrega os Dados
    [Documentation]    Verifica que o botão "Atualizar" dispara nova chamada à API e atualiza os dados.
    [Tags]    relatorios    regressao    admin
    Given o administrador acessa o módulo de Relatórios
    When o usuário clica em Atualizar e os dados são recarregados
    Then a página de Relatórios carrega com os 6 cards consolidados

CT-094 - Data de Última Atualização Exibida
    [Documentation]    Verifica que o cabeçalho exibe o timestamp da última atualização.
    [Tags]    relatorios    visualizacao    admin
    Given o administrador acessa o módulo de Relatórios
    Then a data de última atualização é exibida no cabeçalho

CT-095 - Colaborador Não Acessa Relatórios (AdminGuard)
    [Documentation]    Verifica que o perfil não-ADMIN é bloqueado pelo adminGuard na rota /relatorios.
    [Tags]    relatorios    seguranca    negativo
    [Setup]    Login Colaborador Para Relatorios
    When o colaborador tenta acessar a rota de relatórios diretamente
    Then é redirecionado e não vê o conteúdo de relatórios
    [Teardown]    Close Context

*** Keywords ***
Login Colaborador Para Relatorios
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Preencher Credenciais    ${USER_EMAIL}    ${USER_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

o colaborador tenta acessar a rota de relatórios diretamente
    Go To    ${BASE_URL}/dashboard/relatorios
    Wait For Load State    networkidle

é redirecionado e não vê o conteúdo de relatórios
    ${na_rota}=    Run Keyword And Return Status
    ...    Wait For Elements State    .relatorios-grid    visible    ${SHORT_TIMEOUT}
    Should Be True    not ${na_rota}
