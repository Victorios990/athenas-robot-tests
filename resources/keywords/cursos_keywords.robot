*** Settings ***
Library    Browser
Resource   ../variables.robot
Resource   common_keywords.robot

*** Keywords ***
Navegar Para Cursos
    Navegar Para Seção    cursos    .page-container

Clicar Aba Catálogo
    Click    .aba:has-text("Catálogo")
    Wait For Load State    networkidle

Clicar Aba Meus Cursos
    Click    .aba:has-text("Meus Cursos")
    Wait For Load State    networkidle

Clicar Aba Gerenciar
    Click    .aba:has-text("Gerenciar")
    Wait For Load State    networkidle

Verificar Catálogo Com Cursos
    Wait For Elements State    .curso-card >> nth=0    visible    ${TIMEOUT}
    ${qtd}=    Get Element Count    .curso-card
    Should Be True    ${qtd} >= 1

Iniciar Primeiro Curso Disponível
    ${tem_botao}=    Run Keyword And Return Status
    ...    Wait For Elements State    .btn-iniciar >> nth=0    visible    ${SHORT_TIMEOUT}
    IF    ${tem_botao}
        Click    .btn-iniciar >> nth=0
        Wait For Load State    networkidle
    ELSE
        Log    Nenhum curso disponível para iniciar — já iniciados ou sem cursos
    END

Criar Curso Via Formulário
    [Arguments]    ${titulo}    ${descricao}    ${categoria}    ${nivel}    ${carga}
    Click    .btn-novo-curso
    Wait For Elements State    .form-curso    visible    ${TIMEOUT}
    Fill Text    input[placeholder*="título"]        ${titulo}
    Fill Text    textarea[placeholder*="descrição"]  ${descricao}
    Fill Text    input[placeholder*="categoria"]     ${categoria}
    Select Options By    select[name="nivel"]    label    ${nivel}
    Fill Text    input[placeholder*="carga"]         ${carga}
    Click    .btn-salvar-curso
    Wait For Load State    networkidle

# ─── BDD Steps ────────────────────────────────────────────────────────────────

o usuário acessa o módulo de Cursos
    Navegar Para Cursos

a página de Cursos carrega com as abas
    Wait For Elements State    .abas    visible    ${TIMEOUT}
    ${abas}=    Get Element Count    .aba
    Should Be True    ${abas} >= 2

o catálogo de cursos é exibido com pelo menos um curso
    Clicar Aba Catálogo
    Verificar Catálogo Com Cursos

cada curso exibe título nível categoria e carga horária
    Wait For Elements State    .curso-nivel >> nth=0      visible    ${TIMEOUT}
    Wait For Elements State    .curso-categoria >> nth=0  visible    ${TIMEOUT}
    Wait For Elements State    .curso-horas >> nth=0      visible    ${TIMEOUT}

o usuário inicia um curso pelo catálogo
    Clicar Aba Catálogo
    Iniciar Primeiro Curso Disponível

o curso aparece na aba Meus Cursos
    Clicar Aba Meus Cursos
    Wait For Elements State    .meu-curso-card >> nth=0    visible    ${TIMEOUT}

o admin acessa a aba Gerenciar
    Clicar Aba Gerenciar

a aba Gerenciar exibe a lista de cursos cadastrados
    Wait For Elements State    .admin-curso-item >> nth=0    visible    ${TIMEOUT}

o usuário acessa a aba Meus Cursos
    Clicar Aba Meus Cursos

a aba Meus Cursos exibe progresso dos cursos iniciados
    ${has_cursos}=    Run Keyword And Return Status
    ...    Wait For Elements State    .meu-curso-card >> nth=0    visible    ${SHORT_TIMEOUT}
    IF    not ${has_cursos}
        Wait For Elements State    .estado-vazio    visible    ${TIMEOUT}
    END

os cards de Meus Cursos exibem barra de progresso
    Wait For Elements State    .progresso-circular >> nth=0    visible    ${TIMEOUT}
