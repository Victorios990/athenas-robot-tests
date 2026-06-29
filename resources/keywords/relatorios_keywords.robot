*** Settings ***
Library    Browser
Resource   ../variables.robot
Resource   common_keywords.robot

*** Keywords ***
Navegar Para Relatórios
    Navegar Para Seção    relatorios    .page-container

Verificar Cards de Relatório
    Wait For Elements State    .relatorios-grid    visible    ${TIMEOUT}
    ${cards}=    Get Element Count    .relatorio-card
    Should Be True    ${cards} >= 6

Verificar Card Por Texto
    [Arguments]    ${texto}
    ${card}=    Get Element    .relatorio-card:has-text("${texto}")
    Wait For Elements State    .relatorio-card:has-text("${texto}")    visible    ${TIMEOUT}

Atualizar Relatório
    Click    .btn-refresh
    Wait For Load State    networkidle

# ─── BDD Steps ────────────────────────────────────────────────────────────────

o administrador acessa o módulo de Relatórios
    Navegar Para Relatórios

a página de Relatórios carrega com os 6 cards consolidados
    Verificar Cards de Relatório

o card de Usuários exibe total com ativos e pendentes
    Verificar Card Por Texto    Usuários
    Wait For Elements State    .relatorio-card.azul .card-numero-principal    visible    ${TIMEOUT}

o card de PDIs exibe total e barras por status
    Verificar Card Por Texto    PDIs
    Wait For Elements State    .relatorio-card.verde .pdi-barras    visible    ${TIMEOUT}

o card de Cursos exibe progresso médio
    Verificar Card Por Texto    Cursos
    Wait For Elements State    .relatorio-card.roxo .card-metricas    visible    ${TIMEOUT}

o card de Feedbacks exibe total e contagem do mês
    Verificar Card Por Texto    Feedbacks
    Wait For Elements State    .relatorio-card.amarelo .card-numero-principal    visible    ${TIMEOUT}

o card de Roda da Vida exibe média geral
    Verificar Card Por Texto    Roda da Vida
    Wait For Elements State    .relatorio-card.turquesa .gauge-valor    visible    ${TIMEOUT}

o card de Suporte exibe tickets abertos e resolvidos
    Verificar Card Por Texto    Suporte
    Wait For Elements State    .relatorio-card.cinza .card-numero-principal    visible    ${TIMEOUT}

o usuário clica em Atualizar e os dados são recarregados
    Atualizar Relatório
    Wait For Elements State    .relatorios-grid    visible    ${TIMEOUT}

a data de última atualização é exibida no cabeçalho
    Wait For Elements State    .ultima-atualizacao    visible    ${TIMEOUT}
