*** Settings ***
Library    Browser
Resource   ../variables.robot
Resource   common_keywords.robot

*** Keywords ***
Navegar Para Quiz
    Navegar Para Seção    quiz    .pagina-container

Verificar Quiz Carregado
    Wait For Elements State    .quiz-container    visible    ${TIMEOUT}
    Wait For Elements State    .card-pergunta      visible    ${TIMEOUT}

Verificar Progresso Inicial
    Get Text    .progresso    contains    Pergunta 1

Selecionar Opção
    [Arguments]    ${opcao}
    Click    .btn-opcao:has-text("${opcao}")
    Wait For Elements State    .btn-opcao.selecionada    visible    ${SHORT_TIMEOUT}

Selecionar Primeira Opção
    Click    .btn-opcao >> nth=0
    Wait For Elements State    .btn-opcao.selecionada    visible    ${SHORT_TIMEOUT}

Verificar Botão Responder Habilitado
    Get Element States    .btn-responder    not contains    disabled

Verificar Botão Responder Desabilitado
    Get Element States    .btn-responder    contains    disabled

Avançar Para Próxima Pergunta
    Click    .btn-responder:not([disabled])
    Wait For Load State    networkidle

Responder Todas As Perguntas
    WHILE    True
        ${finalizado}=    Run Keyword And Return Status
        ...    Wait For Elements State    .card-resultado    visible    ${SHORT_TIMEOUT}
        IF    ${finalizado}
            BREAK
        END
        Selecionar Primeira Opção
        Avançar Para Próxima Pergunta
    END

Verificar Tela de Resultado
    Wait For Elements State    .card-resultado    visible    ${TIMEOUT}
    Get Text    .card-resultado    contains    Quiz Finalizado

Verificar Pontuação Final Exibida
    Wait For Elements State    strong[style*="color"]    visible    ${SHORT_TIMEOUT}

Reiniciar Quiz
    Click    .btn-responder:has-text("Tentar Novamente")
    Wait For Elements State    .card-pergunta    visible    ${TIMEOUT}
    Get Text    .progresso    contains    Pergunta 1

# ─── BDD Steps ────────────────────────────────────────────────────────────────

o usuário acessa o módulo de Quiz
    Navegar Para Quiz

a página de quiz é exibida com o cabeçalho
    Wait For Elements State    .cabecalho    visible    ${TIMEOUT}
    Get Text    h1    contains    Quiz

o quiz possui perguntas carregadas
    ${tem_quiz}=    Run Keyword And Return Status    Verificar Quiz Carregado
    Skip If    not ${tem_quiz}    Nenhuma pergunta cadastrada no banco de dados

a primeira pergunta é exibida com suas opções de resposta
    Verificar Progresso Inicial
    ${opcoes}=    Get Element Count    .btn-opcao
    Should Be True    ${opcoes} >= 2

o botão Responder está desabilitado sem seleção
    Verificar Botão Responder Desabilitado

o usuário seleciona a primeira opção disponível
    Selecionar Primeira Opção

o botão Responder está habilitado
    Verificar Botão Responder Habilitado

a opção selecionada recebe destaque visual com a classe selecionada
    Wait For Elements State    .btn-opcao.selecionada    visible    ${SHORT_TIMEOUT}

o usuário responde todas as perguntas do quiz
    Responder Todas As Perguntas

a tela de resultado é exibida com a pontuação final
    Verificar Tela de Resultado
    Verificar Pontuação Final Exibida

o usuário clica em Tentar Novamente
    Click    .btn-responder:has-text("Tentar Novamente")

o quiz é reiniciado a partir da pergunta 1
    Wait For Elements State    .card-pergunta    visible    ${TIMEOUT}
    Get Text    .progresso    contains    Pergunta 1

o banner de recompensa exibe coins XP e nível
    Wait For Elements State    .recompensa-banner    visible    ${TIMEOUT}
    Wait For Elements State    .recompensa-item.coins    visible    ${TIMEOUT}
    Wait For Elements State    .recompensa-item.xp      visible    ${TIMEOUT}
    Wait For Elements State    .recompensa-item.nivel    visible    ${TIMEOUT}

a pontuação final exibida é um número inteiro não-negativo
    ${texto}=    Get Text    .pontuacao-final strong
    ${valor}=    Convert To Integer    ${texto}
    Should Be True    ${valor} >= 0
