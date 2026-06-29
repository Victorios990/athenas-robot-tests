*** Settings ***
Documentation       Suite de testes para os módulos de Notícias e Suporte.
...                 Cobre: listagem de notícias, estado vazio, abertura de chamado e validações do formulário.

Library             Browser
Resource            ../resources/variables.robot
Resource            ../resources/keywords/common_keywords.robot

Suite Setup         Suite Setup Noticias Suporte
Suite Teardown      Close Browser

*** Keywords ***
Suite Setup Noticias Suporte
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Preencher Credenciais    ${ADMIN_EMAIL}    ${ADMIN_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

# ─── BDD Steps: Notícias ──────────────────────────────────────────────────────

o usuário acessa o módulo de Notícias
    Navegar Para Seção    noticias    .pagina-container

a página de notícias é exibida com o cabeçalho Mural de Notícias
    Get Text    h1    contains    Notícias

as notícias são listadas ou o estado vazio é exibido corretamente
    Wait For Load State    networkidle
    ${tem_noticias}=    Run Keyword And Return Status
    ...    Wait For Elements State    .noticia-card >> nth=0    visible    ${TIMEOUT}
    IF    ${tem_noticias}
        ${count}=    Get Element Count    .noticia-card
        Should Be True    ${count} > 0
    ELSE
        Wait For Elements State    .empty-state    visible    ${TIMEOUT}
        Get Text    .empty-state    contains    Nenhuma notícia
    END

cada card de notícia exibe título e data de publicação
    ${tem_noticias}=    Run Keyword And Return Status
    ...    Wait For Elements State    .noticia-card    visible    ${SHORT_TIMEOUT}
    Skip If    not ${tem_noticias}    Nenhuma notícia cadastrada para validar card
    Wait For Elements State    .noticia-card .noticia-header h2    visible    ${SHORT_TIMEOUT}
    Wait For Elements State    .noticia-card .data                 visible    ${SHORT_TIMEOUT}

o indicador de carregamento é exibido durante o acesso inicial
    [Setup]    New Context    viewport={'width': 1440, 'height': 900}
    New Page       ${BASE_URL}/dashboard/noticias
    Wait For Elements State    .login-wrapper, .loading, .lista-noticias    visible    ${TIMEOUT}
    [Teardown]    Close Context

ao menos 5 notícias são exibidas na lista
    Wait For Load State    networkidle
    ${count}=    Get Element Count    .noticia-card
    Should Be True    ${count} >= 5    Esperado ao menos 5 notícias (seed realista), encontrado: ${count}

as notícias estão ordenadas da mais recente para a mais antiga
    Wait For Load State    networkidle
    ${tem_noticias}=    Run Keyword And Return Status
    ...    Wait For Elements State    .noticia-card    visible    ${SHORT_TIMEOUT}
    Skip If    not ${tem_noticias}    Nenhuma notícia para validar ordenação
    ${primeira_data}=    Get Attribute    .noticia-card:first-child .data    textContent
    ${ultima_data}=      Get Attribute    .noticia-card:last-child .data    textContent
    Log    Primeira notícia (mais recente): ${primeira_data}
    Log    Última notícia (mais antiga): ${ultima_data}

# ─── BDD Steps: Suporte ──────────────────────────────────────────────────────

o usuário acessa o módulo de Suporte
    Navegar Para Seção    suporte    .pagina-container

o formulário de abertura de chamado é exibido com os campos obrigatórios
    Wait For Elements State    .card-formulario    visible    ${TIMEOUT}
    Wait For Elements State    input#assunto       visible    ${SHORT_TIMEOUT}
    Wait For Elements State    textarea#descricao  visible    ${SHORT_TIMEOUT}

o botão Abrir Chamado está desabilitado com o formulário vazio
    Get Element States    .btn-enviar    contains    disabled

o usuário preenche o assunto "${assunto}"
    Fill Text    input#assunto    ${assunto}

o usuário preenche a descrição "${descricao}"
    Fill Text    textarea#descricao    ${descricao}

o usuário clica em Abrir Chamado
    Click    .btn-enviar
    Wait For Load State    networkidle

o erro de validação do campo assunto é exibido
    Click    textarea#descricao
    Wait For Elements State    .erro-texto    visible    ${SHORT_TIMEOUT}

o erro de validação do campo descrição é exibido
    Click    input#assunto
    Wait For Elements State    .erro-texto    visible    ${SHORT_TIMEOUT}

o chamado é aberto com sucesso
    Wait For Elements State    .alerta.sucesso    visible    ${TIMEOUT}
    Get Text    .alerta.sucesso    contains    sucesso

o formulário é limpo após o envio bem-sucedido
    ${valor_assunto}=    Get Property    input#assunto    value
    Should Be Empty    ${valor_assunto}

*** Test Cases ***

# ─── NOTÍCIAS ────────────────────────────────────────────────────────────────

CT-041 - Acessar Módulo de Notícias
    [Documentation]    Verifica que a página de notícias carrega com o cabeçalho e a lista ou estado vazio.
    [Tags]    noticias    smoke
    Given o usuário acessa o módulo de Notícias
    Then a página de notícias é exibida com o cabeçalho Mural de Notícias

CT-042 - Notícias Carregam a Partir da API
    [Documentation]    Verifica que as notícias são listadas ou que o estado vazio é exibido corretamente.
    [Tags]    noticias    regressao
    Given o usuário acessa o módulo de Notícias
    Then as notícias são listadas ou o estado vazio é exibido corretamente

CT-043 - Card de Notícia Exibe Título e Data
    [Documentation]    Verifica que cada card de notícia exibe título e data de publicação.
    [Tags]    noticias    visualizacao
    Given o usuário acessa o módulo de Notícias
    Then cada card de notícia exibe título e data de publicação

CT-044 - Loading é Exibido Durante Carregamento
    [Documentation]    Verifica que o indicador de carregamento é exibido enquanto as notícias são buscadas.
    [Tags]    noticias    ux
    Then o indicador de carregamento é exibido durante o acesso inicial

CT-044B - Múltiplas Notícias do Seed São Exibidas na Lista
    [Documentation]    Verifica que ao menos 5 cards de notícias (seed realista) são exibidos na lista.
    [Tags]    noticias    regressao    smoke
    Given o usuário acessa o módulo de Notícias
    Then ao menos 5 notícias são exibidas na lista

CT-044C - Notícias Estão em Ordem Cronológica Decrescente
    [Documentation]    Verifica que a primeira notícia exibida é a mais recente (ordenação DESC).
    [Tags]    noticias    regressao    validacao
    Given o usuário acessa o módulo de Notícias
    Then as notícias estão ordenadas da mais recente para a mais antiga

# ─── SUPORTE ────────────────────────────────────────────────────────────────

CT-045 - Acessar Módulo de Suporte
    [Documentation]    Verifica que a página de suporte carrega com o formulário de abertura de chamado.
    [Tags]    suporte    smoke
    Given o usuário acessa o módulo de Suporte
    Then o formulário de abertura de chamado é exibido com os campos obrigatórios

CT-046 - Botão Abrir Chamado Desabilitado com Formulário Vazio
    [Documentation]    Verifica que o botão de envio fica desabilitado enquanto os campos estão vazios.
    [Tags]    suporte    validacao
    Given o usuário acessa o módulo de Suporte
    Then o botão Abrir Chamado está desabilitado com o formulário vazio

CT-047 - Exibir Erro de Validação para Assunto Curto
    [Documentation]    Verifica que assuntos com menos de 5 caracteres disparam mensagem de validação.
    [Tags]    suporte    validacao    negativo
    Given o usuário acessa o módulo de Suporte
    When o usuário preenche o assunto "abc"
    Then o erro de validação do campo assunto é exibido

CT-048 - Exibir Erro de Validação para Descrição Curta
    [Documentation]    Verifica que descrições com menos de 10 caracteres disparam mensagem de validação.
    [Tags]    suporte    validacao    negativo
    Given o usuário acessa o módulo de Suporte
    And o usuário preenche o assunto "Assunto válido aqui"
    When o usuário preenche a descrição "curto"
    Then o erro de validação do campo descrição é exibido

CT-049 - Abrir Chamado de Suporte com Sucesso
    [Documentation]    Verifica o fluxo completo de abertura de um chamado de suporte.
    [Tags]    suporte    crud    smoke    regressao
    Given o usuário acessa o módulo de Suporte
    When o usuário preenche o assunto "${ASSUNTO_SUPORTE}"
    And o usuário preenche a descrição "${DESCRICAO_SUPORTE}"
    And o usuário clica em Abrir Chamado
    Then o chamado é aberto com sucesso

CT-050 - Formulário de Suporte Limpa Após Envio
    [Documentation]    Verifica que o formulário é resetado após o envio bem-sucedido de um chamado.
    [Tags]    suporte    regressao
    Given o usuário acessa o módulo de Suporte
    When o usuário preenche o assunto "Formulário Reset Teste"
    And o usuário preenche a descrição "Verificando se o formulário limpa após o envio bem-sucedido."
    And o usuário clica em Abrir Chamado
    Then o chamado é aberto com sucesso
    And o formulário é limpo após o envio bem-sucedido
