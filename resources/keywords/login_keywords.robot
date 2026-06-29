*** Settings ***
Library    Browser
Resource   ../variables.robot
Resource   common_keywords.robot

*** Keywords ***
Verificar Tela Inicial de Login
    Wait For Elements State    .brand-panel    visible    ${TIMEOUT}
    Wait For Elements State    .form-section   visible    ${TIMEOUT}

Verificar Formulário de Login Visível
    Wait For Elements State    .form-section                              visible    ${TIMEOUT}
    Wait For Elements State    .form-section input[type="email"]          visible    ${TIMEOUT}
    Wait For Elements State    .form-section input[type="password"]       visible    ${TIMEOUT}
    Wait For Elements State    .form-section .btn-primary                 visible    ${TIMEOUT}

Login Com Credenciais Inválidas
    [Arguments]    ${email}    ${senha}    ${msg_esperada}
    Preencher Credenciais    ${email}    ${senha}
    Submeter Login
    Wait For Elements State    .error-msg    visible    ${TIMEOUT}
    Get Text    .error-msg    contains    ${msg_esperada}

Fazer Logout
    Click    .btn-logout
    Wait For Elements State    .login-page    visible    ${TIMEOUT}

# ─── BDD Steps ────────────────────────────────────────────────────────────────

o usuário acessa a aplicação Athenas
    Wait For Load State    networkidle
    Wait For Elements State    .form-section    visible    ${TIMEOUT}

a tela de login é exibida com painel de branding e formulário
    Verificar Tela Inicial de Login

o formulário de login é exibido com campos de e-mail e senha
    Verificar Formulário de Login Visível

o usuário preenche o e-mail "${email}" e a senha "${senha}"
    Preencher Credenciais    ${email}    ${senha}

o usuário clica em Entrar
    Submeter Login

o usuário é redirecionado ao dashboard
    Verificar Redirecionamento Dashboard

o badge ADMIN é exibido no header
    Wait For Elements State    li[routerlink="/dashboard/relatorios"]    visible    30s

a mensagem de erro "${msg}" é exibida no formulário
    Wait For Elements State    .error-msg    visible    ${TIMEOUT}
    Get Text    .error-msg    contains    ${msg}

o usuário tenta submeter o formulário de login sem preencher os campos
    Click    .form-section .btn-primary
    Sleep    500ms

o formulário permanece aberto sem enviar a requisição
    Wait For Elements State    .form-section    visible    ${SHORT_TIMEOUT}

o usuário realiza logout clicando em Sair
    Fazer Logout

a tela de login é exibida após o logout
    Wait For Elements State    .login-page    visible    ${TIMEOUT}

o usuário tenta acessar a rota "${url}" sem estar autenticado
    New Page    ${url}
    Wait For Load State    networkidle

o acesso à rota protegida sem autenticação redireciona para o login
    Wait For Elements State    .login-page    visible    ${TIMEOUT}

o usuário clica no ícone de olho para alternar a visibilidade da senha
    Click    .form-section .eye-icon

a senha é exibida como texto visível
    Wait For Elements State    .form-section input[type="text"]      visible    ${SHORT_TIMEOUT}

a senha volta a ser ocultada
    Wait For Elements State    .form-section input[type="password"]   visible    ${SHORT_TIMEOUT}
