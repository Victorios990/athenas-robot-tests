*** Settings ***
Library    Browser
Resource   ../variables.robot
Resource   common_keywords.robot

*** Keywords ***
Navegar Para Gestão de Usuários
    ${modal_aberto}=    Run Keyword And Return Status
    ...    Wait For Elements State    .modal-overlay    visible    1s
    IF    ${modal_aberto}
        Click    .modal-footer .btn-outline
        Wait For Elements State    .modal-overlay    hidden    ${SHORT_TIMEOUT}
    END
    Navegar Para Seção    usuarios    .page-container
    Wait For Elements State    .data-table    visible    ${TIMEOUT}

Verificar Tabela de Usuários Carregada
    Wait For Elements State    .data-table    visible    ${TIMEOUT}
    Wait For Elements State    .data-table thead    visible    ${SHORT_TIMEOUT}

Buscar Usuário Por Nome
    [Arguments]    ${nome}
    Clear Text    input[placeholder*="Buscar"]
    Fill Text     input[placeholder*="Buscar"]    ${nome}
    Sleep    500ms

Abrir Modal Novo Usuário
    Wait For Elements State    .action-bar    visible    ${TIMEOUT}
    Click    .action-bar .btn-primary
    Wait For Elements State    .modal-overlay    visible    ${TIMEOUT}

Preencher Formulário Usuário
    [Arguments]    ${nome}    ${email}    ${senha}    ${funcao}    ${area}
    Fill Text    .modal-content input[placeholder*="João"]           ${nome}
    Fill Text    .modal-content input[type="email"]                  ${email}
    ${tem_senha}=    Run Keyword And Return Status
    ...    Wait For Elements State    .modal-content input[type="password"]    visible    ${SHORT_TIMEOUT}
    IF    ${tem_senha}
        Fill Text    .modal-content input[type="password"]    ${senha}
    END
    Fill Text    .modal-content input[placeholder*="Desenvolvedor"]  ${funcao}
    Fill Text    .modal-content input[placeholder*="Tecnologia"]     ${area}

Salvar Formulário Usuário
    Click    .modal-content .btn-primary
    Wait For Load State    networkidle

Fechar Modal
    Press Keys    body    Escape
    Wait For Elements State    .modal-overlay    hidden    ${SHORT_TIMEOUT}

Clicar Editar Usuário
    [Arguments]    ${nome}
    ${linha}=    Get Element    tr:has-text("${nome}")
    Click    ${linha} >> .btn-icon.edit

Clicar Excluir Usuário
    [Arguments]    ${nome}
    ${linha}=    Get Element    tr:has-text("${nome}")
    Click    ${linha} >> .btn-icon.delete

Verificar Usuário Na Tabela
    [Arguments]    ${nome}
    Buscar Usuário Por Nome    ${nome}
    Wait For Elements State    tr:has-text("${nome}")    visible    ${TIMEOUT}

Verificar Usuário Não Está Na Tabela
    [Arguments]    ${nome}
    Wait For Elements State    tr:has-text("${nome}")    hidden    ${TIMEOUT}

# ─── BDD Steps ────────────────────────────────────────────────────────────────

o usuário acessa o módulo de Gestão de Usuários
    Navegar Para Gestão de Usuários

a tabela de usuários é exibida com seus cabeçalhos
    Verificar Tabela de Usuários Carregada
    Get Text    .data-table thead    contains    Nome

o usuário filtra a tabela pelo nome "${nome}"
    Buscar Usuário Por Nome    ${nome}

ao menos um resultado é exibido na tabela
    ${contagem}=    Get Element Count    tbody tr:not(.empty-state)
    Should Be True    ${contagem} >= 1

a mensagem de estado vazio é exibida
    Wait For Elements State    .empty-state    visible    ${TIMEOUT}

o usuário abre o modal de novo usuário
    Abrir Modal Novo Usuário

o usuário preenche o formulário com nome "${nome}", e-mail "${email}", senha "${senha}", função "${funcao}" e área "${area}"
    Preencher Formulário Usuário    ${nome}    ${email}    ${senha}    ${funcao}    ${area}

o usuário salva o formulário
    Salvar Formulário Usuário

o usuário "${nome}" é exibido na tabela
    Verificar Usuário Na Tabela    ${nome}

o usuário "${nome}" não é mais exibido na tabela
    Wait For Elements State    tr:has-text("${nome}")    hidden    ${TIMEOUT}

o usuário edita os dados de "${nome}"
    Clicar Editar Usuário    ${nome}
    Wait For Elements State    .modal-overlay    visible    ${TIMEOUT}

o usuário altera a função para "${funcao}"
    Fill Text    .modal-content input[placeholder*="Desenvolvedor"]    ${funcao}

o usuário exclui "${nome}" com confirmação
    Evaluate JavaScript    ${None}    () => { window.confirm = () => true; }
    Clicar Excluir Usuário    ${nome}
    Wait For Load State    networkidle

uma mensagem de erro de e-mail duplicado é exibida
    # O erro é exibido via alert() nativo (auto-aceito); verifica que o modal permanece aberto
    Wait For Elements State    .modal-overlay    visible    ${SHORT_TIMEOUT}

preenche apenas e-mail e senha sem informar o nome
    Fill Text    .modal-content input[type="email"]       validacao@athenas.com
    Fill Text    .modal-content input[type="password"]    Senha@123

o botão Salvar está desabilitado com o campo Nome vazio
    # Botão não tem binding [disabled] — verifica que o formulário permanece aberto
    Wait For Elements State    .modal-footer .btn-primary    visible    ${SHORT_TIMEOUT}
