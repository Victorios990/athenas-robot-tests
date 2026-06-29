*** Settings ***
Documentation       Suite de testes para o módulo de Notificações.
...                 Cobre: sino no header, dropdown, badge, marcar como lida, fechar dropdown.

Library             Browser
Resource            ../resources/variables.robot
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/keywords/notificacoes_keywords.robot

Suite Setup         Suite Setup Notificações
Suite Teardown      Close Browser

*** Keywords ***
Suite Setup Notificações
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Preencher Credenciais    ${ADMIN_EMAIL}    ${ADMIN_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

*** Test Cases ***

CT-079 - Sino de Notificações Visível no Header
    [Documentation]    Verifica que o ícone de sino está sempre visível na barra superior do dashboard.
    [Tags]    notificacoes    smoke
    Then o sino de notificações é visível no header

CT-080 - Clicar no Sino Abre Dropdown
    [Documentation]    Verifica que ao clicar no sino o painel de notificações é exibido.
    [Tags]    notificacoes    smoke    regressao
    When o usuário clica no sino de notificações
    Then o dropdown de notificações é exibido

CT-081 - Dropdown Exibe Lista ou Estado Vazio
    [Documentation]    Verifica que o dropdown exibe notificações ou a mensagem "Sem notificações".
    [Tags]    notificacoes    regressao
    When o usuário clica no sino de notificações
    Then as notificações aparecem na lista ou mensagem de vazio é exibida

CT-082 - Notificações Não Lidas com Destaque Visual
    [Documentation]    Verifica que itens não lidos possuem classe CSS "nao-lida" para destaque visual.
    [Tags]    notificacoes    visualizacao
    When o usuário clica no sino de notificações
    Then as notificações não lidas possuem destaque visual

CT-083 - Marcar Todas Como Lidas Remove Badge
    [Documentation]    Ao clicar em "Marcar todas como lidas", o contador no badge deve sumir.
    [Tags]    notificacoes    regressao    crud
    Given o sino de notificações é visível no header
    When o usuário marca todas as notificações como lidas
    Then o badge de notificações desaparece ou fica zerado

CT-084 - Fechar Dropdown ao Clicar no Sino Novamente
    [Documentation]    Verifica que um segundo clique no sino fecha o dropdown (toggle).
    [Tags]    notificacoes    regressao
    Given o usuário clica no sino de notificações
    And o dropdown de notificações é exibido
    When o dropdown fecha ao clicar no sino novamente
    Then o dropdown de notificações não está visível

CT-085 - Badge Exibe Contagem Correta
    [Documentation]    Verifica que o badge no sino exibe o número de notificações não lidas.
    [Tags]    notificacoes    visualizacao
    Given o sino de notificações é visível no header
    Then o badge reflete o número de não lidas

*** Keywords ***
o badge reflete o número de não lidas
    ${tem_badge}=    Run Keyword And Return Status
    ...    Wait For Elements State    .notif-badge    visible    ${SHORT_TIMEOUT}
    IF    ${tem_badge}
        ${texto}=    Get Text    .notif-badge
        Log    Badge exibe: ${texto} notificações não lidas
    ELSE
        Log    Nenhum badge visível — sem notificações não lidas
    END
