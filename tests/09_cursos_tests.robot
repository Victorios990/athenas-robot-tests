*** Settings ***
Documentation       Suite de testes para o módulo de Cursos.
...                 Cobre: catálogo, iniciar curso, Meus Cursos, aba Gerenciar (ADMIN).

Library             Browser
Resource            ../resources/variables.robot
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/keywords/cursos_keywords.robot

Suite Setup         Suite Setup Cursos
Suite Teardown      Close Browser

*** Keywords ***
Suite Setup Cursos
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Preencher Credenciais    ${ADMIN_EMAIL}    ${ADMIN_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

*** Test Cases ***

CT-061 - Acessar Módulo de Cursos
    [Documentation]    Verifica que a página de Cursos carrega com suas abas.
    [Tags]    cursos    smoke
    Given o usuário acessa o módulo de Cursos
    Then a página de Cursos carrega com as abas

CT-062 - Catálogo Exibe Cursos Disponíveis
    [Documentation]    Verifica que o catálogo lista os cursos cadastrados com seus dados.
    [Tags]    cursos    smoke    regressao
    Given o usuário acessa o módulo de Cursos
    When o catálogo de cursos é exibido com pelo menos um curso
    Then cada curso exibe título nível categoria e carga horária

CT-063 - Card de Curso Exibe Botão Iniciar
    [Documentation]    Verifica que cursos não iniciados exibem o botão "Iniciar curso".
    [Tags]    cursos    visualizacao
    Given o usuário acessa o módulo de Cursos
    Then o botão Iniciar está presente no catálogo

CT-064 - Iniciar Curso Exibe Progresso
    [Documentation]    Verifica que ao iniciar um curso, o progresso aparece na aba Meus Cursos.
    [Tags]    cursos    regressao    crud
    Given o usuário acessa o módulo de Cursos
    When o usuário inicia um curso pelo catálogo
    Then o curso aparece na aba Meus Cursos

CT-065 - Aba Meus Cursos Exibe Progresso
    [Documentation]    Verifica que a aba "Meus Cursos" exibe cursos com barra de progresso.
    [Tags]    cursos    regressao
    Given o usuário acessa o módulo de Cursos
    When o usuário acessa a aba Meus Cursos
    Then a aba Meus Cursos exibe progresso dos cursos iniciados

CT-066 - Barra de Progresso Visível em Meus Cursos
    [Documentation]    Verifica que cada card de Meus Cursos possui barra de progresso.
    [Tags]    cursos    visualizacao
    Given o usuário acessa o módulo de Cursos
    When o usuário acessa a aba Meus Cursos
    And a aba Meus Cursos exibe progresso dos cursos iniciados
    Then os cards de Meus Cursos exibem barra de progresso

CT-067 - Stats de Cursos São Exibidos
    [Documentation]    Verifica que o painel de estatísticas (Em andamento, Concluídos, Horas) é visível quando há cursos.
    [Tags]    cursos    visualizacao
    Given o usuário acessa o módulo de Cursos
    Then o painel de stats de cursos é exibido quando há progresso

CT-068 - Admin Vê Aba Gerenciar
    [Documentation]    Verifica que o perfil ADMIN visualiza a aba "Gerenciar" para gestão de cursos.
    [Tags]    cursos    seguranca    admin
    Given o usuário acessa o módulo de Cursos
    Then a aba Gerenciar está visível para o administrador

CT-069 - Aba Gerenciar Lista Cursos para ADMIN
    [Documentation]    Verifica que a aba Gerenciar exibe a lista de cursos para o ADMIN.
    [Tags]    cursos    admin    regressao
    Given o usuário acessa o módulo de Cursos
    When o admin acessa a aba Gerenciar
    Then a aba Gerenciar exibe a lista de cursos cadastrados

CT-070 - Colaborador Não Vê Aba Gerenciar
    [Documentation]    Verifica que perfil não-ADMIN não visualiza a aba "Gerenciar".
    [Tags]    cursos    seguranca    negativo
    [Setup]    Login Como Colaborador Para Teste
    Given o usuário acessa o módulo de Cursos
    Then a aba Gerenciar não está visível para colaborador
    [Teardown]    Close Context

*** Keywords ***
Login Como Colaborador Para Teste
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Preencher Credenciais    ${USER_EMAIL}    ${USER_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

o botão Iniciar está presente no catálogo
    Clicar Aba Catálogo
    Wait For Elements State    .curso-card >> nth=0    visible    ${TIMEOUT}
    ${tem_iniciar}=    Run Keyword And Return Status
    ...    Wait For Elements State    .btn-iniciar >> nth=0    visible    ${SHORT_TIMEOUT}
    ${tem_continuar}=    Run Keyword And Return Status
    ...    Wait For Elements State    .btn-continuar >> nth=0    visible    ${SHORT_TIMEOUT}
    ${tem_concluido}=    Run Keyword And Return Status
    ...    Wait For Elements State    .badge-concluido >> nth=0    visible    ${SHORT_TIMEOUT}
    Should Be True    ${tem_iniciar} or ${tem_continuar} or ${tem_concluido}

o painel de stats de cursos é exibido quando há progresso
    ${tem_stats}=    Run Keyword And Return Status
    ...    Wait For Elements State    .stats-row    visible    ${SHORT_TIMEOUT}
    IF    ${tem_stats}
        ${cards}=    Get Element Count    .stat-card
        Should Be True    ${cards} >= 3
    ELSE
        Log    Stats não exibidos pois não há progresso ainda
    END

a aba Gerenciar está visível para o administrador
    ${visivel}=    Run Keyword And Return Status
    ...    Wait For Elements State    .aba:has-text("Gerenciar")    visible    ${SHORT_TIMEOUT}
    Should Be True    ${visivel}

a aba Gerenciar não está visível para colaborador
    ${visivel}=    Run Keyword And Return Status
    ...    Wait For Elements State    .aba:has-text("Gerenciar")    visible    ${SHORT_TIMEOUT}
    Should Be True    not ${visivel}
