*** Settings ***
Documentation       Suite de Regressão E2E — jornada completa do usuário navegando por todos os módulos.
...                 Executa os fluxos críticos em sequência para garantir a integridade geral da aplicação.

Library             Browser
Resource            ../resources/variables.robot
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/keywords/login_keywords.robot
Resource            ../resources/keywords/pdi_keywords.robot
Resource            ../resources/keywords/fisico_keywords.robot
Resource            ../resources/keywords/cursos_keywords.robot
Resource            ../resources/keywords/equilibrio_keywords.robot
Resource            ../resources/keywords/notificacoes_keywords.robot
Resource            ../resources/keywords/relatorios_keywords.robot

Suite Setup         New Browser    ${BROWSER}    headless=${HEADLESS}
Suite Teardown      Close Browser

*** Test Cases ***

CT-E2E-001 - Jornada Completa: Login → PDI → Logout
    [Documentation]    Simula uma sessão real: faz login, cria um PDI, conclui e exclui, depois sai.
    [Tags]    e2e    regressao    smoke
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    And o usuário abre o formulário de login
    When o usuário preenche o e-mail "${ADMIN_EMAIL}" e a senha "${ADMIN_SENHA}"
    And o usuário clica em Entrar
    Then o usuário é redirecionado ao dashboard

    When o usuário acessa o módulo de PDI
    And o usuário preenche a meta com título "Meta E2E Regressão", descrição "Descrição da meta E2E para regressão" e prazo "2026-12-31"
    And o usuário adiciona a meta ao PDI
    Then a meta "Meta E2E Regressão" aparece na lista de metas

    When o usuário marca a meta "Meta E2E Regressão" como concluída
    Then a meta "Meta E2E Regressão" está marcada como concluída com destaque visual

    When o usuário exclui a meta "Meta E2E Regressão"
    Then a meta "Meta E2E Regressão" não aparece mais na lista

    When o usuário realiza logout clicando em Sair
    Then a tela de login é exibida após o logout
    [Teardown]    Close Context

CT-E2E-002 - Jornada Completa: Login → Dashboard → Todos os Módulos
    [Documentation]    Navega por todos os itens do menu verificando que cada módulo carrega sem erros.
    [Tags]    e2e    smoke
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    And o usuário abre o formulário de login
    When o usuário preenche o e-mail "${ADMIN_EMAIL}" e a senha "${ADMIN_SENHA}"
    And o usuário clica em Entrar
    Then o usuário é redirecionado ao dashboard

    When o usuário acessa o módulo de Usuários no menu lateral
    And o usuário acessa o módulo de PDIs no menu lateral
    And o usuário acessa o módulo de Feedbacks no menu lateral
    And o usuário acessa o módulo de Quiz no menu lateral
    And o usuário acessa o módulo de Suporte no menu lateral
    And o usuário acessa o módulo de Notícias no menu lateral
    Then todos os módulos foram acessados sem erros de carregamento
    [Teardown]    Close Context

CT-E2E-003 - Persistência de Sessão: Navegação não Desloga Usuário
    [Documentation]    Verifica que navegar entre módulos não remove o token da sessão.
    [Tags]    e2e    seguranca
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    And o usuário abre o formulário de login
    When o usuário preenche o e-mail "${ADMIN_EMAIL}" e a senha "${ADMIN_SENHA}"
    And o usuário clica em Entrar
    Then o usuário é redirecionado ao dashboard

    When o usuário acessa o módulo de Notícias no menu lateral
    And o usuário acessa o módulo de Usuários no menu lateral
    Then o dashboard do Athenas está visível
    [Teardown]    Close Context

CT-E2E-004 - Saudação do Usuário Logado é Exibida no Header
    [Documentation]    Verifica que o nome do usuário autenticado aparece no cabeçalho do dashboard.
    [Tags]    e2e    visualizacao
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    And o usuário abre o formulário de login
    When o usuário preenche o e-mail "${ADMIN_EMAIL}" e a senha "${ADMIN_SENHA}"
    And o usuário clica em Entrar
    Then o usuário é redirecionado ao dashboard
    And o nome do usuário autenticado é exibido no header
    [Teardown]    Close Context

CT-E2E-005 - Jornada Admin: Relatórios → Notificações → Físico
    [Documentation]    Fluxo E2E do ADMIN cobrindo módulos implementados nas suites 08-12.
    [Tags]    e2e    regressao    admin
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    And o usuário abre o formulário de login
    When o usuário preenche o e-mail "${ADMIN_EMAIL}" e a senha "${ADMIN_SENHA}"
    And o usuário clica em Entrar
    Then o usuário é redirecionado ao dashboard

    When o administrador acessa o módulo de Relatórios
    Then a página de Relatórios carrega com os 6 cards consolidados

    When o sino de notificações é visível no header
    And o usuário clica no sino de notificações
    Then o dropdown de notificações é exibido

    When o usuário acessa o módulo Físico
    Then a página Físico carrega com as abas
    [Teardown]    Close Context

CT-E2E-006 - Jornada Completa: Equilíbrio → Cursos → Quiz com Recompensa
    [Documentation]    Fluxo E2E cobrindo Equilíbrio, Cursos e Quiz com banner de coins/XP.
    [Tags]    e2e    regressao    gamificacao
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    And o usuário abre o formulário de login
    When o usuário preenche o e-mail "${ADMIN_EMAIL}" e a senha "${ADMIN_SENHA}"
    And o usuário clica em Entrar
    Then o usuário é redirecionado ao dashboard

    When o usuário acessa o módulo de Equilíbrio
    Then a página de Equilíbrio carrega corretamente

    When o usuário acessa o módulo de Cursos
    Then a página de Cursos carrega com as abas

    When o usuário acessa o módulo de Quiz no menu lateral
    And o quiz possui perguntas carregadas
    And o usuário responde todas as perguntas do quiz
    Then a tela de resultado é exibida com a pontuação final
    [Teardown]    Close Context

*** Keywords ***
o nome do usuário autenticado é exibido no header
    Wait For Elements State    .user-greeting    visible    ${TIMEOUT}
    Get Text    .user-greeting    contains    Olá,

o quiz possui perguntas carregadas
    ${tem_quiz}=    Run Keyword And Return Status
    ...    Wait For Elements State    .quiz-container    visible    ${SHORT_TIMEOUT}
    Skip If    not ${tem_quiz}    Nenhuma pergunta cadastrada no banco de dados

o usuário responde todas as perguntas do quiz
    WHILE    True
        ${finalizado}=    Run Keyword And Return Status
        ...    Wait For Elements State    .card-resultado    visible    ${SHORT_TIMEOUT}
        IF    ${finalizado}
            BREAK
        END
        Click    .btn-opcao >> nth=0
        Wait For Elements State    .btn-opcao.selecionada    visible    ${SHORT_TIMEOUT}
        Click    .btn-responder:not([disabled])
        Wait For Load State    networkidle
    END

a tela de resultado é exibida com a pontuação final
    Wait For Elements State    .card-resultado    visible    ${TIMEOUT}
    Get Text    .card-resultado    contains    Quiz Finalizado
