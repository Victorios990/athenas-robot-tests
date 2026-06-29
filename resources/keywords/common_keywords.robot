*** Settings ***
Library    Browser
Resource   ../variables.robot

*** Keywords ***
Abrir Navegador na Aplicação
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle

Fechar Navegador
    Close Browser

Realizar Login Como Admin
    Abrir Navegador na Aplicação
    Preencher Credenciais    ${ADMIN_EMAIL}    ${ADMIN_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

Realizar Login Como Colaborador
    Abrir Navegador na Aplicação
    Preencher Credenciais    ${USER_EMAIL}    ${USER_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

Preencher Credenciais
    [Arguments]    ${email}    ${senha}
    Fill Text    .form-section input[type="email"]       ${email}
    Fill Text    .form-section input[type="password"]    ${senha}

Submeter Login
    Click    .form-section .btn-primary
    Wait For Load State    networkidle

Verificar Redirecionamento Dashboard
    Wait For Elements State    .sidebar    visible    30s
    Get Url    contains    /dashboard

Navegar Para Seção
    [Arguments]    ${rota}    ${seletor_pagina}
    Click    li[routerlink="/dashboard/${rota}"]
    Wait For Elements State    ${seletor_pagina}    visible    ${TIMEOUT}

Verificar Mensagem de Erro
    [Arguments]    ${mensagem}
    Wait For Elements State    .error-msg    visible    ${SHORT_TIMEOUT}
    Get Text    .error-msg    contains    ${mensagem}

Verificar Mensagem de Sucesso
    [Arguments]    ${seletor}    ${texto}
    Wait For Elements State    ${seletor}    visible    ${TIMEOUT}
    Get Text    ${seletor}    contains    ${texto}

Screenshot de Falha
    [Arguments]    ${nome}
    Take Screenshot    filename=falha_${nome}

Aguardar Carregamento
    Wait For Load State    networkidle
    Sleep    500ms

# ─── BDD Steps ────────────────────────────────────────────────────────────────

uma sessão de navegador é iniciada
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle

o usuário está autenticado como administrador
    Preencher Credenciais    ${ADMIN_EMAIL}    ${ADMIN_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

o dashboard do Athenas está visível
    Wait For Elements State    .sidebar    visible    ${TIMEOUT}
    Get Url    contains    /dashboard

o usuário acessa o módulo de Usuários no menu lateral
    Click    li[routerlink="/dashboard/usuarios"]
    Wait For Elements State    .data-table    visible    ${TIMEOUT}

o usuário acessa o módulo de PDIs no menu lateral
    Click    li[routerlink="/dashboard/pdis"]
    Wait For Elements State    .pdi-container    visible    ${TIMEOUT}

o usuário acessa o módulo de Feedbacks no menu lateral
    Click    li[routerlink="/dashboard/feedbacks"]
    Wait For Elements State    .tabs-nav    visible    ${TIMEOUT}

o usuário acessa o módulo de Quiz no menu lateral
    Click    li[routerlink="/dashboard/quiz"]
    Wait For Elements State    .pagina-container    visible    ${TIMEOUT}

o usuário acessa o módulo de Suporte no menu lateral
    Click    li[routerlink="/dashboard/suporte"]
    Wait For Elements State    .card-formulario    visible    ${TIMEOUT}

o usuário acessa o módulo de Notícias no menu lateral
    Click    li[routerlink="/dashboard/noticias"]
    Wait For Elements State    .pagina-container    visible    ${TIMEOUT}

o usuário acessa o módulo de Cursos no menu lateral
    Click    li[routerlink="/dashboard/cursos"]
    Wait For Elements State    .page-container    visible    ${TIMEOUT}

o usuário acessa o módulo de Equilíbrio no menu lateral
    Click    li[routerlink="/dashboard/equilibrio"]
    Wait For Elements State    .page-container    visible    ${TIMEOUT}

o usuário acessa o módulo de Físico no menu lateral
    Click    li[routerlink="/dashboard/fisico"]
    Wait For Elements State    .page-container    visible    ${TIMEOUT}

o usuário acessa o módulo de Relatórios no menu lateral
    Click    li[routerlink="/dashboard/relatorios"]
    Wait For Elements State    .page-container    visible    ${TIMEOUT}

todos os módulos foram acessados sem erros de carregamento
    Get Url    contains    /dashboard
