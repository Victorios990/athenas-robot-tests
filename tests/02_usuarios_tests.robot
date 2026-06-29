*** Settings ***
Documentation       Suite de testes para o módulo de Gestão de Usuários.
...                 Cobre: listagem, busca, CRUD completo e validações de formulário.

Library             Browser
Resource            ../resources/variables.robot
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/keywords/usuarios_keywords.robot

Suite Setup         Suite Setup Usuarios
Suite Teardown      Close Browser

*** Keywords ***
Suite Setup Usuarios
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Preencher Credenciais    ${ADMIN_EMAIL}    ${ADMIN_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

*** Test Cases ***

CT-010 - Acessar Módulo de Gestão de Usuários
    [Documentation]    Verifica que a página de usuários carrega com a tabela e seus cabeçalhos.
    [Tags]    usuarios    smoke
    Given o usuário acessa o módulo de Gestão de Usuários
    Then a tabela de usuários é exibida com seus cabeçalhos

CT-011 - Buscar Usuário Por Nome
    [Documentation]    Verifica que a busca filtra os usuários exibidos na tabela.
    [Tags]    usuarios    busca
    Given o usuário acessa o módulo de Gestão de Usuários
    And a tabela de usuários é exibida com seus cabeçalhos
    When o usuário filtra a tabela pelo nome "admin"
    Then ao menos um resultado é exibido na tabela

CT-012 - Busca Sem Resultado Exibe Estado Vazio
    [Documentation]    Verifica que uma busca sem resultado exibe a mensagem de estado vazio.
    [Tags]    usuarios    busca    negativo
    Given o usuário acessa o módulo de Gestão de Usuários
    When o usuário filtra a tabela pelo nome "zzzzzzznaoexiste"
    Then a mensagem de estado vazio é exibida

CT-013 - Criar Novo Usuário com Sucesso
    [Documentation]    Verifica o fluxo completo de criação de um novo usuário.
    [Tags]    usuarios    crud    regressao
    Given o usuário acessa o módulo de Gestão de Usuários
    When o usuário abre o modal de novo usuário
    And o usuário preenche o formulário com nome "${NOME_USUARIO_TESTE}", e-mail "${EMAIL_USUARIO_TESTE}", senha "${SENHA_USUARIO_TESTE}", função "${FUNCAO_USUARIO_TESTE}" e área "${AREA_USUARIO_TESTE}"
    And o usuário salva o formulário
    Then o usuário "${NOME_USUARIO_TESTE}" é exibido na tabela

CT-014 - Editar Usuário Existente
    [Documentation]    Verifica que os dados de um usuário podem ser alterados via modal de edição.
    [Tags]    usuarios    crud
    Given o usuário acessa o módulo de Gestão de Usuários
    And o usuário filtra a tabela pelo nome "${NOME_USUARIO_TESTE}"
    When o usuário edita os dados de "${NOME_USUARIO_TESTE}"
    And o usuário altera a função para "Sênior QA"
    And o usuário salva o formulário
    Then o usuário "${NOME_USUARIO_TESTE}" é exibido na tabela

CT-015 - Excluir Usuário
    [Documentation]    Verifica que um usuário pode ser excluído e desaparece da listagem.
    [Tags]    usuarios    crud    regressao
    Given o usuário acessa o módulo de Gestão de Usuários
    And o usuário filtra a tabela pelo nome "${NOME_USUARIO_TESTE}"
    When o usuário exclui "${NOME_USUARIO_TESTE}" com confirmação
    And o usuário filtra a tabela pelo nome "${NOME_USUARIO_TESTE}"
    Then o usuário "${NOME_USUARIO_TESTE}" não é mais exibido na tabela

CT-016 - Não Permitir Criar Usuário com Email Duplicado
    [Documentation]    Verifica que tentativa de cadastro com e-mail já existente exibe mensagem de erro.
    [Tags]    usuarios    negativo    validacao
    Given o usuário acessa o módulo de Gestão de Usuários
    When o usuário abre o modal de novo usuário
    And o usuário preenche o formulário com nome "Usuário Duplicado", e-mail "${ADMIN_EMAIL}", senha "Senha@123", função "Analista" e área "TI"
    And o usuário salva o formulário
    Then uma mensagem de erro de e-mail duplicado é exibida
    [Teardown]    Run Keyword And Ignore Error    Click    .modal-footer .btn-outline

CT-017 - Validar Campo Nome Obrigatório
    [Documentation]    Verifica que o formulário não pode ser submetido sem o campo Nome.
    [Tags]    usuarios    validacao    negativo
    Given o usuário acessa o módulo de Gestão de Usuários
    When o usuário abre o modal de novo usuário
    And preenche apenas e-mail e senha sem informar o nome
    Then o botão Salvar está desabilitado com o campo Nome vazio
    [Teardown]    Run Keyword And Ignore Error    Click    .modal-footer .btn-outline
