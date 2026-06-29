*** Settings ***
Documentation       Suite de testes para o módulo de PDI (Plano de Desenvolvimento Individual).
...                 Cobre: listagem, criação, mudança de status e exclusão de metas.

Library             Browser
Resource            ../resources/variables.robot
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/keywords/pdi_keywords.robot

Suite Setup         Suite Setup PDI
Suite Teardown      Close Browser

*** Keywords ***
Suite Setup PDI
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Preencher Credenciais    ${ADMIN_EMAIL}    ${ADMIN_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

*** Test Cases ***

CT-018 - Acessar Módulo de PDI
    [Documentation]    Verifica que a página de PDI carrega com o formulário e a lista.
    [Tags]    pdi    smoke
    Given o usuário acessa o módulo de PDI
    Then o formulário e a lista de metas são exibidos

CT-019 - Botão Adicionar Desabilitado Sem Título
    [Documentation]    Verifica que o botão "Adicionar Meta" fica desabilitado enquanto o título estiver vazio.
    [Tags]    pdi    validacao
    Given o usuário acessa o módulo de PDI
    Then o botão Adicionar Meta está desabilitado com o campo Título vazio

CT-020 - Criar Nova Meta PDI com Sucesso
    [Documentation]    Verifica o fluxo completo de criação de uma nova meta no PDI.
    [Tags]    pdi    crud    smoke    regressao
    Given o usuário acessa o módulo de PDI
    When o usuário preenche a meta com título "${TITULO_PDI_TESTE}", descrição "${DESCRICAO_PDI_TESTE}", prazo "2026-12-31" e status "Em Andamento"
    And o usuário adiciona a meta ao PDI
    Then a meta "${TITULO_PDI_TESTE}" aparece na lista de metas

CT-021 - Verificar Status Inicial da Meta Criada
    [Documentation]    Verifica que a meta recém-criada exibe o status correto.
    [Tags]    pdi    regressao
    Given o usuário acessa o módulo de PDI
    And a meta "${TITULO_PDI_TESTE}" aparece na lista de metas
    Then a meta "${TITULO_PDI_TESTE}" exibe o status "Em Andamento"

CT-022 - Concluir Meta PDI
    [Documentation]    Verifica que uma meta pode ser marcada como "Concluído" e recebe a classe visual correta.
    [Tags]    pdi    crud    regressao
    Given o usuário acessa o módulo de PDI
    When o usuário marca a meta "${TITULO_PDI_TESTE}" como concluída
    Then a meta "${TITULO_PDI_TESTE}" está marcada como concluída com destaque visual

CT-023 - Reabrir Meta PDI Concluída
    [Documentation]    Verifica que uma meta concluída pode ser reaberta, voltando ao status "A Fazer".
    [Tags]    pdi    crud
    Given o usuário acessa o módulo de PDI
    When o usuário reabre a meta "${TITULO_PDI_TESTE}"
    Then a meta "${TITULO_PDI_TESTE}" exibe o status "A Fazer"

CT-024 - Excluir Meta PDI
    [Documentation]    Verifica que uma meta pode ser excluída e desaparece da lista.
    [Tags]    pdi    crud    regressao
    Given o usuário acessa o módulo de PDI
    When o usuário exclui a meta "${TITULO_PDI_TESTE}"
    Then a meta "${TITULO_PDI_TESTE}" não aparece mais na lista

CT-025 - Criar Meta com Status "A Fazer" (padrão)
    [Documentation]    Verifica que ao não informar status, a meta é criada com status padrão "A Fazer".
    [Tags]    pdi    regressao
    Given o usuário acessa o módulo de PDI
    When o usuário preenche a meta com título "Meta Status Padrão", descrição "${DESCRICAO_PDI_TESTE}" e prazo "2026-12-31"
    And o usuário adiciona a meta ao PDI
    Then a meta "Meta Status Padrão" exibe o status "A Fazer"
    [Teardown]    Excluir Meta    Meta Status Padrão
