*** Settings ***
Documentation       Suite de smoke tests com Selenium (SeleniumLibrary + Chrome).
...                 Cobre os fluxos principais do Athenas usando WebDriver diretamente,
...                 complementando a cobertura E2E já feita com Browser Library (Playwright).

Library             SeleniumLibrary    timeout=15s    implicit_wait=2s
Resource            ../resources/variables.robot
Resource            ../resources/keywords/selenium_keywords.robot

Suite Teardown      Fechar Navegador Selenium

*** Test Cases ***

# ─── AUTENTICAÇÃO ─────────────────────────────────────────────────────────────

SEL-CT-001 - Tela de Login é Exibida com Formulário Visível no Acesso Inicial
    [Documentation]    Verifica que a tela inicial do Athenas carrega o painel de branding e o formulário de login via Selenium.
    [Tags]    selenium    smoke    login
    Given o navegador Selenium é aberto
    Then Wait Until Element Is Visible    css:.brand-panel    timeout=15s
    And Wait Until Element Is Visible    css:.form-section    timeout=10s

SEL-CT-002 - Login com Administrador é Realizado com Sucesso
    [Documentation]    Verifica o fluxo completo de login como admin via Selenium e acesso ao dashboard.
    [Tags]    selenium    smoke    login    regressao
    Given o navegador Selenium é aberto
    When o usuário realiza login como administrador via Selenium
    Then o dashboard é exibido corretamente via Selenium

SEL-CT-003 - Login com Credenciais Inválidas Exibe Mensagem de Erro
    [Documentation]    Verifica que credenciais inválidas exibem mensagem de erro no formulário via Selenium.
    [Tags]    selenium    smoke    login    negativo
    Given o navegador Selenium é aberto
    When o usuário tenta login com credenciais inválidas via Selenium
    Then mensagem de erro de login é exibida via Selenium

# ─── NAVEGAÇÃO ────────────────────────────────────────────────────────────────

SEL-CT-004 - Dashboard Exibe Sidebar e Rotas Principais
    [Documentation]    Verifica que o dashboard renderiza a sidebar com os links de navegação via Selenium.
    [Tags]    selenium    smoke    navegacao
    Given o navegador Selenium é aberto
    When o usuário realiza login como administrador via Selenium
    Then Wait Until Element Is Visible    css:.sidebar    timeout=10s
    And Element Should Be Visible    css:li[routerlink="/dashboard/pdis"]
    And Element Should Be Visible    css:li[routerlink="/dashboard/usuarios"]
    And Element Should Be Visible    css:li[routerlink="/dashboard/noticias"]

SEL-CT-005 - Navegação para Módulo de Notícias
    [Documentation]    Verifica que o módulo de Notícias carrega corretamente a partir do menu lateral via Selenium.
    [Tags]    selenium    smoke    noticias    navegacao
    Given o navegador Selenium é aberto
    And o usuário realiza login como administrador via Selenium
    When o usuário navega para o módulo de Notícias via Selenium
    Then o módulo de Notícias é carregado via Selenium

SEL-CT-006 - Navegação para Módulo de PDIs
    [Documentation]    Verifica que o módulo de PDIs carrega corretamente via Selenium.
    [Tags]    selenium    smoke    pdi    navegacao
    Given o navegador Selenium é aberto
    And o usuário realiza login como administrador via Selenium
    When o usuário navega para o módulo de PDIs via Selenium
    Then o módulo de PDIs é carregado via Selenium

SEL-CT-007 - Navegação para Módulo de Suporte
    [Documentation]    Verifica que o formulário de Suporte é exibido com todos os campos obrigatórios via Selenium.
    [Tags]    selenium    smoke    suporte    navegacao
    Given o navegador Selenium é aberto
    And o usuário realiza login como administrador via Selenium
    When o usuário navega para o módulo de Suporte via Selenium
    Then o formulário de Suporte é exibido via Selenium

# ─── LOGOUT ───────────────────────────────────────────────────────────────────

SEL-CT-008 - Logout Redireciona para a Tela de Login
    [Documentation]    Verifica que ao clicar em Sair a sessão é encerrada e o usuário retorna à tela de login via Selenium.
    [Tags]    selenium    smoke    login    regressao
    Given o navegador Selenium é aberto
    And o usuário realiza login como administrador via Selenium
    When o usuário realiza logout via Selenium
    Then a tela de login é exibida novamente via Selenium
