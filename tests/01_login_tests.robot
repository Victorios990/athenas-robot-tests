*** Settings ***
Documentation       Suite de testes para o fluxo de autenticação da plataforma Athenas.
...                 Cobre: exibição da tela, formulário visível, login válido, erros de validação e logout.

Library             Browser
Resource            ../resources/variables.robot
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/keywords/login_keywords.robot

Suite Setup         New Browser    ${BROWSER}    headless=${HEADLESS}
Suite Teardown      Close Browser

*** Test Cases ***

CT-001 - Exibir Tela de Login com Painel de Branding e Formulário
    [Documentation]    Verifica que a tela de login exibe o painel de branding Athenas e o formulário diretamente.
    [Tags]    login    smoke
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    Then a tela de login é exibida com painel de branding e formulário
    [Teardown]    Close Context

CT-002 - Formulário de Login Visível Imediatamente Sem Interação
    [Documentation]    Verifica que o formulário de login já está visível ao abrir a aplicação, sem necessidade de clicar em nenhum botão.
    [Tags]    login    navegacao
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    Then o formulário de login é exibido com campos de e-mail e senha
    [Teardown]    Close Context

CT-003 - Toggle de Visibilidade da Senha
    [Documentation]    Verifica que o ícone de olho alterna a senha entre oculta e visível.
    [Tags]    login    usabilidade
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    When o usuário clica no ícone de olho para alternar a visibilidade da senha
    Then a senha é exibida como texto visível
    When o usuário clica no ícone de olho para alternar a visibilidade da senha
    Then a senha volta a ser ocultada
    [Teardown]    Close Context

CT-004 - Login com Sucesso como Administrador
    [Documentation]    Verifica que um admin consegue logar e é redirecionado ao dashboard.
    [Tags]    login    smoke    regressao
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    When o usuário preenche o e-mail "${ADMIN_EMAIL}" e a senha "${ADMIN_SENHA}"
    And o usuário clica em Entrar
    Then o usuário é redirecionado ao dashboard
    And o badge ADMIN é exibido no header
    [Teardown]    Close Context

CT-005 - Login com Senha Incorreta
    [Documentation]    Verifica que a mensagem de erro é exibida ao informar senha errada.
    [Tags]    login    negativo
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    When o usuário preenche o e-mail "${ADMIN_EMAIL}" e a senha "${SENHA_INVALIDA}"
    And o usuário clica em Entrar
    Then a mensagem de erro "Senha incorreta" é exibida no formulário
    [Teardown]    Close Context

CT-006 - Login com Email Não Cadastrado
    [Documentation]    Verifica que a mensagem de erro é exibida ao informar e-mail inexistente.
    [Tags]    login    negativo
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    When o usuário preenche o e-mail "naoexiste@athenas.com" e a senha "qualquersenha"
    And o usuário clica em Entrar
    Then a mensagem de erro "Usuário não encontrado" é exibida no formulário
    [Teardown]    Close Context

CT-007 - Login com Campos Vazios Não Envia Requisição
    [Documentation]    Verifica que o botão "Entrar" com campos vazios não gera requisição ao servidor.
    [Tags]    login    negativo    validacao
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    When o usuário tenta submeter o formulário de login sem preencher os campos
    Then o formulário permanece aberto sem enviar a requisição
    [Teardown]    Close Context

CT-008 - Logout Redireciona para a Tela de Login
    [Documentation]    Verifica que clicar em "Sair" encerra a sessão e volta para o login.
    [Tags]    login    smoke    regressao
    [Setup]    uma sessão de navegador é iniciada
    Given o usuário acessa a aplicação Athenas
    When o usuário preenche o e-mail "${ADMIN_EMAIL}" e a senha "${ADMIN_SENHA}"
    And o usuário clica em Entrar
    And o usuário é redirecionado ao dashboard
    When o usuário realiza logout clicando em Sair
    Then a tela de login é exibida após o logout
    [Teardown]    Close Context

CT-009 - Acesso Direto ao Dashboard Sem Login Redireciona ao Login
    [Documentation]    Verifica que tentar acessar uma rota protegida sem estar autenticado redireciona para login.
    [Tags]    login    seguranca
    [Setup]    New Context    viewport={'width': 1440, 'height': 900}
    Given o usuário tenta acessar a rota "${BASE_URL}/dashboard/home" sem estar autenticado
    Then o acesso à rota protegida sem autenticação redireciona para o login
    [Teardown]    Close Context
