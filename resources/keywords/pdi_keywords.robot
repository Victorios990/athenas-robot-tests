*** Settings ***
Library    Browser
Resource   ../variables.robot
Resource   common_keywords.robot

*** Keywords ***
Navegar Para Meu PDI
    Navegar Para Seção    pdis    .pdi-container

Preencher Formulário PDI
    [Arguments]    ${titulo}    ${descricao}    ${prazo}    ${status}=A Fazer
    Fill Text    input[formcontrolname="titulo"]          ${titulo}
    Fill Text    textarea[formcontrolname="descricao"]    ${descricao}
    Fill Text    input[formcontrolname="prazo"]           ${prazo}
    Select Options By    select[formcontrolname="status"]    text    ${status}

Salvar Meta PDI
    Click    button[type="submit"]:has-text("Adicionar Meta")
    Wait For Load State    networkidle

Verificar Meta Na Lista
    [Arguments]    ${titulo}
    Wait For Elements State    .meta-card:has-text("${titulo}") >> nth=0    visible    ${TIMEOUT}

Verificar Meta Não Na Lista
    [Arguments]    ${titulo}
    Wait For Load State    networkidle
    ${count}=    Get Element Count    .meta-card:has-text("${titulo}")
    Should Be True    ${count} == 0    Meta "${titulo}" ainda aparece na lista!

Concluir Meta
    [Arguments]    ${titulo}
    ${card}=    Get Element    .meta-card:has-text("${titulo}") >> nth=0
    Click    ${card} >> .btn-sucesso

Reabrir Meta
    [Arguments]    ${titulo}
    ${card}=    Get Element    .meta-card:has-text("${titulo}") >> nth=0
    Click    ${card} >> .btn-secundario

Excluir Meta
    [Arguments]    ${titulo}
    Evaluate JavaScript    ${None}    () => { window.confirm = () => true; }
    ${card}=    Get Element    .meta-card:has-text("${titulo}") >> nth=0
    Click    ${card} >> .btn-perigo
    Wait For Load State    networkidle
    Sleep    500ms

Verificar Status Meta
    [Arguments]    ${titulo}    ${status}
    ${card}=    Get Element    .meta-card:has-text("${titulo}") >> nth=0
    Get Text    ${card} >> .status-badge    contains    ${status}

Verificar Meta Concluída
    [Arguments]    ${titulo}
    Wait For Elements State    .meta-card.concluida:has-text("${titulo}") >> nth=0    visible    ${TIMEOUT}

Verificar Botão Adicionar Desabilitado Com Título Vazio
    Clear Text    input[formcontrolname="titulo"]
    Get Element States    button[type="submit"]:has-text("Adicionar Meta")    contains    disabled

# ─── BDD Steps ────────────────────────────────────────────────────────────────

o usuário acessa o módulo de PDI
    Navegar Para Meu PDI

o formulário e a lista de metas são exibidos
    Wait For Elements State    .form-card     visible    ${TIMEOUT}
    Wait For Elements State    .lista-metas   visible    ${TIMEOUT}

o botão Adicionar Meta está desabilitado com o campo Título vazio
    Verificar Botão Adicionar Desabilitado Com Título Vazio

o usuário preenche a meta com título "${titulo}", descrição "${descricao}", prazo "${prazo}" e status "${status}"
    Preencher Formulário PDI    ${titulo}    ${descricao}    ${prazo}    ${status}

o usuário preenche a meta com título "${titulo}", descrição "${descricao}" e prazo "${prazo}"
    Preencher Formulário PDI    ${titulo}    ${descricao}    ${prazo}

o usuário adiciona a meta ao PDI
    Salvar Meta PDI

a meta "${titulo}" aparece na lista de metas
    Verificar Meta Na Lista    ${titulo}

a meta "${titulo}" exibe o status "${status}"
    Verificar Status Meta    ${titulo}    ${status}

o usuário marca a meta "${titulo}" como concluída
    Concluir Meta    ${titulo}
    Aguardar Carregamento

a meta "${titulo}" está marcada como concluída com destaque visual
    Verificar Meta Concluída    ${titulo}
    Verificar Status Meta    ${titulo}    Concluído

o usuário reabre a meta "${titulo}"
    Reabrir Meta    ${titulo}
    Aguardar Carregamento

o usuário exclui a meta "${titulo}"
    Excluir Meta    ${titulo}

a meta "${titulo}" não aparece mais na lista
    Verificar Meta Não Na Lista    ${titulo}
