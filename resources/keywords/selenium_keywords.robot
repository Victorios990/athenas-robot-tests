*** Settings ***
Library    SeleniumLibrary    timeout=15s    implicit_wait=2s
Resource   ../variables.robot

*** Variables ***
${SEL_BROWSER}     Chrome
${SEL_HEADLESS}    True

*** Keywords ***
Abrir Navegador Selenium
    [Documentation]    Abre Chrome via SeleniumLibrary usando webdriver_manager para driver compatível.
    ${driver_path}=    Evaluate
    ...    __import__('webdriver_manager.chrome', fromlist=['ChromeDriverManager']).ChromeDriverManager().install()
    ${service}=    Evaluate
    ...    __import__('selenium.webdriver.chrome.service', fromlist=['Service']).Service('${driver_path}')
    IF    '${SEL_HEADLESS}' == 'True'
        Open Browser    ${BASE_URL}    ${SEL_BROWSER}    service=${service}
        ...    options=add_argument("--headless=new");add_argument("--window-size=1440,900");add_argument("--no-sandbox");add_argument("--disable-dev-shm-usage")
    ELSE
        Open Browser    ${BASE_URL}    ${SEL_BROWSER}    service=${service}
        ...    options=add_argument("--window-size=1440,900");add_argument("--no-sandbox")
    END
    Set Window Size    1440    900

Fechar Navegador Selenium
    Close All Browsers

# ─── Login ────────────────────────────────────────────────────────────────────

Aguardar Formulario Login Selenium
    Wait Until Element Is Visible    css:.form-section    timeout=15s
    Wait Until Element Is Visible    css:.form-section input[type="email"]    timeout=10s

Preencher Login Selenium
    [Arguments]    ${email}    ${senha}
    Wait Until Element Is Visible    css:.form-section input[type="email"]
    Input Text        css:.form-section input[type="email"]       ${email}
    Input Password    css:.form-section input[type="password"]    ${senha}

Submeter Login Selenium
    Click Element    css:.form-section .btn-primary
    Wait Until Element Is Visible    css:.sidebar    timeout=15s

Realizar Login Selenium
    [Arguments]    ${email}    ${senha}
    Aguardar Formulario Login Selenium
    Preencher Login Selenium    ${email}    ${senha}
    Submeter Login Selenium

Verificar Dashboard Selenium
    Wait Until Element Is Visible    css:.sidebar    timeout=15s
    Location Should Contain          /dashboard

Fazer Logout Selenium
    Wait Until Element Is Visible    css:.btn-logout    timeout=10s
    Click Element    css:.btn-logout
    Wait Until Element Is Visible    css:.login-page    timeout=10s

# ─── Navegação ────────────────────────────────────────────────────────────────

Navegar Para Módulo Selenium
    [Arguments]    ${rota}    ${seletor_pagina}
    Click Element                    css:li[routerlink="/dashboard/${rota}"]
    Wait Until Element Is Visible    css:${seletor_pagina}    timeout=15s

# ─── BDD Steps Selenium ───────────────────────────────────────────────────────

o navegador Selenium é aberto
    Abrir Navegador Selenium
    Aguardar Formulario Login Selenium

o usuário realiza login como administrador via Selenium
    Realizar Login Selenium    ${ADMIN_EMAIL}    ${ADMIN_SENHA}

o dashboard é exibido corretamente via Selenium
    Verificar Dashboard Selenium

o usuário navega para o módulo de Notícias via Selenium
    Navegar Para Módulo Selenium    noticias    .pagina-container

o módulo de Notícias é carregado via Selenium
    Wait Until Element Is Visible    css:h1    timeout=10s
    Element Should Contain           css:h1    Notícias

o usuário navega para o módulo de PDIs via Selenium
    Navegar Para Módulo Selenium    pdis    .pdi-container

o módulo de PDIs é carregado via Selenium
    Wait Until Element Is Visible    css:.pdi-container    timeout=10s

o usuário navega para o módulo de Suporte via Selenium
    Navegar Para Módulo Selenium    suporte    .pagina-container

o formulário de Suporte é exibido via Selenium
    Wait Until Element Is Visible    css:.card-formulario    timeout=10s
    Element Should Be Visible        css:input#assunto
    Element Should Be Visible        css:textarea#descricao

o usuário tenta login com credenciais inválidas via Selenium
    Aguardar Formulario Login Selenium
    Preencher Login Selenium    invalido@athenas.com    senhaerrada999
    Click Element    css:.form-section .btn-primary

mensagem de erro de login é exibida via Selenium
    Wait Until Element Is Visible    css:.error-msg    timeout=10s

o usuário realiza logout via Selenium
    Fazer Logout Selenium

a tela de login é exibida novamente via Selenium
    Wait Until Element Is Visible    css:.login-page    timeout=10s
