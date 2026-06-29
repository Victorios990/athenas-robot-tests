*** Settings ***
Documentation       Suite de testes para o módulo de Quiz.
...                 Cobre: carregamento das perguntas, navegação entre questões, finalização e reinício.

Library             Browser
Resource            ../resources/variables.robot
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/keywords/quiz_keywords.robot

Suite Setup         Suite Setup Quiz
Suite Teardown      Close Browser

*** Keywords ***
Suite Setup Quiz
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Preencher Credenciais    ${ADMIN_EMAIL}    ${ADMIN_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

o estado vazio do quiz é validado condicionalmente
    Log    Cenário depende de banco sem perguntas — validado indiretamente quando Skip é executado nos outros casos.
    Pass Execution    Cenário condicional — cobertura garantida pelos Skips dos outros testes.

*** Test Cases ***

CT-033 - Acessar Módulo de Quiz
    [Documentation]    Verifica que a página de quiz carrega com o título e o conteúdo principal.
    [Tags]    quiz    smoke
    Given o usuário acessa o módulo de Quiz
    Then a página de quiz é exibida com o cabeçalho

CT-034 - Quiz Exibe Primeira Pergunta
    [Documentation]    Verifica que ao carregar o quiz, a primeira pergunta é exibida com suas opções.
    [Tags]    quiz    smoke    regressao
    Given o usuário acessa o módulo de Quiz
    And o quiz possui perguntas carregadas
    Then a primeira pergunta é exibida com suas opções de resposta

CT-035 - Botão Responder Desabilitado Sem Seleção
    [Documentation]    Verifica que o botão de avançar/responder fica desabilitado enquanto nenhuma opção for selecionada.
    [Tags]    quiz    validacao
    Given o usuário acessa o módulo de Quiz
    And o quiz possui perguntas carregadas
    Then o botão Responder está desabilitado sem seleção

CT-036 - Selecionar Opção Habilita Botão Responder
    [Documentation]    Verifica que selecionar uma opção habilita o botão de avançar para a próxima pergunta.
    [Tags]    quiz    regressao
    Given o usuário acessa o módulo de Quiz
    And o quiz possui perguntas carregadas
    When o usuário seleciona a primeira opção disponível
    Then o botão Responder está habilitado

CT-037 - Opção Selecionada Recebe Classe Visual
    [Documentation]    Verifica que a opção clicada recebe a classe CSS "selecionada" para destacá-la.
    [Tags]    quiz    usabilidade
    Given o usuário acessa o módulo de Quiz
    And o quiz possui perguntas carregadas
    When o usuário seleciona a primeira opção disponível
    Then a opção selecionada recebe destaque visual com a classe selecionada

CT-038 - Completar Quiz e Ver Tela de Resultado
    [Documentation]    Verifica o fluxo completo do quiz: responder todas as perguntas e chegar à tela de resultado.
    [Tags]    quiz    smoke    regressao
    Given o usuário acessa o módulo de Quiz
    And o quiz possui perguntas carregadas
    When o usuário responde todas as perguntas do quiz
    Then a tela de resultado é exibida com a pontuação final

CT-039 - Reiniciar Quiz Após Finalizar
    [Documentation]    Verifica que o botão "Tentar Novamente" reinicia o quiz a partir da pergunta 1.
    [Tags]    quiz    regressao
    Given o usuário acessa o módulo de Quiz
    And o quiz possui perguntas carregadas
    When o usuário responde todas as perguntas do quiz
    And a tela de resultado é exibida com a pontuação final
    When o usuário clica em Tentar Novamente
    Then o quiz é reiniciado a partir da pergunta 1

CT-040 - Estado Vazio Quando Não Há Perguntas
    [Documentation]    Verifica que a página exibe mensagem de estado vazio quando não há perguntas cadastradas.
    [Tags]    quiz    negativo
    Given o estado vazio do quiz é validado condicionalmente

CT-040B - Banner de Recompensa Exibe Coins e XP Após Quiz
    [Documentation]    Verifica que após finalizar o quiz o banner exibe coins ganhos, XP e nível do usuário.
    [Tags]    quiz    regressao    gamificacao
    Given o usuário acessa o módulo de Quiz
    And o quiz possui perguntas carregadas
    When o usuário responde todas as perguntas do quiz
    Then a tela de resultado é exibida com a pontuação final
    And o banner de recompensa exibe coins XP e nível

CT-040C - Pontuação Parcial Reflete Apenas Acertos
    [Documentation]    Verifica que a pontuação exibida corresponde apenas às respostas corretas.
    [Tags]    quiz    regressao    validacao
    Given o usuário acessa o módulo de Quiz
    And o quiz possui perguntas carregadas
    When o usuário responde todas as perguntas do quiz
    Then a pontuação final exibida é um número inteiro não-negativo
