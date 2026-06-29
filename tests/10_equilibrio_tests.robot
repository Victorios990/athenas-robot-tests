*** Settings ***
Documentation       Suite de testes para o módulo de Equilíbrio (Roda da Vida).
...                 Cobre: estado vazio, iniciar avaliação, sliders, salvar, radar chart, histórico.

Library             Browser
Resource            ../resources/variables.robot
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/keywords/equilibrio_keywords.robot

Suite Setup         Suite Setup Equilíbrio
Suite Teardown      Close Browser

*** Keywords ***
Suite Setup Equilíbrio
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Preencher Credenciais    ${ADMIN_EMAIL}    ${ADMIN_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

*** Test Cases ***

CT-071 - Acessar Módulo de Equilíbrio
    [Documentation]    Verifica que a página de Equilíbrio carrega corretamente.
    [Tags]    equilibrio    smoke
    Given o usuário acessa o módulo de Equilíbrio
    Then a página de Equilíbrio carrega corretamente

CT-072 - Estado Inicial Exibe Botão de Primeira Avaliação
    [Documentation]    Quando não há avaliação anterior, a página exibe estado vazio com CTA.
    [Tags]    equilibrio    smoke
    Given o usuário acessa o módulo de Equilíbrio
    Then o estado inicial ou resultado é exibido corretamente

CT-073 - Iniciar Avaliação Exibe Formulário com 8 Dimensões
    [Documentation]    Ao clicar em nova avaliação, o formulário com 8 sliders é exibido.
    [Tags]    equilibrio    regressao
    Given o usuário acessa o módulo de Equilíbrio
    When o usuário inicia uma nova avaliação da Roda da Vida
    Then o formulário de avaliação exibe as 8 dimensões com sliders

CT-074 - Prévia de Média É Exibida no Formulário
    [Documentation]    Verifica que a prévia de média geral é atualizada no rodapé durante o preenchimento.
    [Tags]    equilibrio    visualizacao
    Given o usuário acessa o módulo de Equilíbrio
    When o usuário inicia uma nova avaliação da Roda da Vida
    Then a prévia de média geral é exibida no rodapé do formulário

CT-075 - Cancelar Avaliação Retorna à Tela Anterior
    [Documentation]    O botão Cancelar fecha o formulário sem salvar dados.
    [Tags]    equilibrio    validacao
    Given o usuário acessa o módulo de Equilíbrio
    When o usuário inicia uma nova avaliação da Roda da Vida
    And o usuário cancela a avaliação em andamento
    Then o modo de avaliação é fechado sem salvar

CT-076 - Salvar Avaliação Exibe Radar Chart
    [Documentation]    Após salvar, o radar chart Canvas é renderizado com os dados da avaliação.
    [Tags]    equilibrio    regressao    smoke
    Given o usuário acessa o módulo de Equilíbrio
    When o usuário inicia uma nova avaliação da Roda da Vida
    And o usuário salva a avaliação com as notas padrão
    Then o radar chart da Roda da Vida é exibido

CT-077 - Resultado Exibe Detalhamento por Área
    [Documentation]    Após salvar, as barras de progresso por dimensão são exibidas.
    [Tags]    equilibrio    regressao
    Given o usuário acessa o módulo de Equilíbrio
    When o resultado da Roda da Vida está disponível
    Then o detalhamento por área é exibido com barras coloridas

CT-078 - Média Geral da Última Avaliação Exibida
    [Documentation]    Verifica que a média geral da última avaliação é mostrada na tela de resultado.
    [Tags]    equilibrio    regressao
    Given o usuário acessa o módulo de Equilíbrio
    When o resultado da Roda da Vida está disponível
    Then a média geral da última avaliação é exibida

*** Keywords ***
o estado inicial ou resultado é exibido corretamente
    ${tem_estado_vazio}=    Run Keyword And Return Status
    ...    Wait For Elements State    .estado-vazio    visible    ${SHORT_TIMEOUT}
    ${tem_resultado}=    Run Keyword And Return Status
    ...    Wait For Elements State    .resultado-layout    visible    ${SHORT_TIMEOUT}
    Should Be True    ${tem_estado_vazio} or ${tem_resultado}

o resultado da Roda da Vida está disponível
    ${tem_resultado}=    Run Keyword And Return Status
    ...    Wait For Elements State    .resultado-layout    visible    ${SHORT_TIMEOUT}
    IF    not ${tem_resultado}
        o usuário inicia uma nova avaliação da Roda da Vida
        o usuário salva a avaliação com as notas padrão
    END
    Wait For Elements State    .resultado-layout    visible    ${TIMEOUT}
