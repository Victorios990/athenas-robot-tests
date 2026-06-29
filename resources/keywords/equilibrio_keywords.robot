*** Settings ***
Library    Browser
Resource   ../variables.robot
Resource   common_keywords.robot

*** Keywords ***
Navegar Para Equilíbrio
    Navegar Para Seção    equilibrio    .page-container

Iniciar Nova Avaliação
    # Se já estiver em modo avaliação (de um teste anterior), cancela primeiro
    ${em_modo}=    Run Keyword And Return Status
    ...    Wait For Elements State    .avaliacao-container    visible    2s
    IF    ${em_modo}
        Click    .btn-cancelar
        Wait For Elements State    .avaliacao-container    hidden    ${TIMEOUT}
    END
    Wait For Elements State    .btn-nova    visible    ${TIMEOUT}
    Click    .btn-nova >> nth=0
    Wait For Elements State    .avaliacao-container    visible    ${TIMEOUT}

Ajustar Slider Dimensão
    [Arguments]    ${index}    ${valor}
    ${slider}=    Get Element    .slider >> nth=${index}
    Fill Text    .slider >> nth=${index}    ${valor}

Salvar Avaliação
    Click    .btn-salvar
    Wait For Load State    networkidle

# ─── BDD Steps ────────────────────────────────────────────────────────────────

o usuário acessa o módulo de Equilíbrio
    Navegar Para Equilíbrio

a página de Equilíbrio carrega corretamente
    Wait For Elements State    .page-header    visible    ${TIMEOUT}
    Get Text    .page-header h2    contains    Equilíbrio

o usuário inicia uma nova avaliação da Roda da Vida
    Iniciar Nova Avaliação

o formulário de avaliação exibe as 8 dimensões com sliders
    Wait For Elements State    .dimensoes-grid    visible    ${TIMEOUT}
    ${sliders}=    Get Element Count    .slider
    Should Be True    ${sliders} >= 8

a prévia de média geral é exibida no rodapé do formulário
    Wait For Elements State    .media-preview    visible    ${TIMEOUT}
    Get Text    .media-preview    contains    Média geral

o usuário salva a avaliação com as notas padrão
    Click    .btn-salvar
    Wait For Load State    networkidle

o radar chart da Roda da Vida é exibido
    Wait For Elements State    canvas    visible    ${TIMEOUT}

o detalhamento por área é exibido com barras coloridas
    Wait For Elements State    .dimensoes-resultado    visible    ${TIMEOUT}
    Wait For Elements State    .dimensao-barra >> nth=0    visible    ${TIMEOUT}
    ${barras}=    Get Element Count    .dimensao-barra
    Should Be True    ${barras} >= 8

a média geral da última avaliação é exibida
    Wait For Elements State    .media-geral    visible    ${TIMEOUT}

o usuário cancela a avaliação em andamento
    Click    .btn-cancelar
    Wait For Elements State    .page-header    visible    ${TIMEOUT}

o modo de avaliação é fechado sem salvar
    ${avaliando}=    Run Keyword And Return Status
    ...    Wait For Elements State    .avaliacao-container    visible    ${SHORT_TIMEOUT}
    Should Be True    not ${avaliando}
