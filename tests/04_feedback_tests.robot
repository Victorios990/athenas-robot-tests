*** Settings ***
Documentation       Suite de testes para o módulo de Feedbacks.
...                 Cobre: navegação entre abas, visualização de feedbacks recebidos e envio de novo feedback.

Library             Browser
Resource            ../resources/variables.robot
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/keywords/feedback_keywords.robot

Suite Setup         Suite Setup Feedbacks
Suite Teardown      Close Browser

*** Keywords ***
Suite Setup Feedbacks
    New Browser    ${BROWSER}    headless=${HEADLESS}
    New Context    viewport={'width': 1440, 'height': 900}
    Set Browser Timeout    30s
    New Page       ${BASE_URL}
    Wait For Load State    networkidle
    Preencher Credenciais    ${ADMIN_EMAIL}    ${ADMIN_SENHA}
    Submeter Login
    Verificar Redirecionamento Dashboard

*** Test Cases ***

CT-026 - Acessar Módulo de Feedbacks
    [Documentation]    Verifica que a página de feedbacks carrega com as abas de navegação.
    [Tags]    feedback    smoke
    Given o usuário acessa o módulo de Feedbacks
    Then as abas de navegação de feedback são exibidas
    And a aba Recebidos está ativa por padrão

CT-027 - Aba Recebidos Exibe Lista ou Estado Vazio
    [Documentation]    Verifica que a aba "Recebidos" carrega a grade de feedbacks ou exibe estado vazio.
    [Tags]    feedback    smoke
    Given o usuário acessa o módulo de Feedbacks
    Then a grade de feedbacks recebidos é exibida ou estado vazio é mostrado

CT-028 - Navegar Entre Abas de Feedback
    [Documentation]    Verifica a alternância entre as abas "Recebidos" e "Enviar Feedback".
    [Tags]    feedback    navegacao
    Given o usuário acessa o módulo de Feedbacks
    When o usuário navega para a aba Enviar Feedback
    Then o formulário de envio de feedback é exibido com os campos obrigatórios
    When o usuário navega para a aba Recebidos
    Then a aba Recebidos é exibida com a grade de feedbacks

CT-029 - Visualizar Formulário de Envio de Feedback
    [Documentation]    Verifica que o formulário de envio possui select de destinatário, tipo e textarea.
    [Tags]    feedback    smoke
    Given o usuário acessa o módulo de Feedbacks
    When o usuário navega para a aba Enviar Feedback
    Then o formulário de envio de feedback é exibido com os campos obrigatórios

CT-030 - Enviar Feedback Positivo com Sucesso
    [Documentation]    Verifica o fluxo completo de envio de um feedback positivo para um colega.
    [Tags]    feedback    crud    regressao
    Given o usuário acessa o módulo de Feedbacks
    And o usuário navega para a aba Enviar Feedback
    When o usuário seleciona o primeiro colega disponível como destinatário
    And o usuário seleciona o tipo de feedback "Positivo"
    And o usuário preenche a mensagem "${MENSAGEM_FEEDBACK}"
    And o usuário envia o feedback
    Then o feedback é enviado com sucesso

CT-031 - Selecionar Tipo Construtivo Altera Seleção Visual
    [Documentation]    Verifica que clicar no radio "Construtivo" altera o tipo selecionado.
    [Tags]    feedback    usabilidade
    Given o usuário acessa o módulo de Feedbacks
    And o usuário navega para a aba Enviar Feedback
    When o usuário seleciona o tipo de feedback "Construtivo"
    Then o tipo Construtivo está selecionado

CT-032 - Feedback Card Exibe Badge de Tipo
    [Documentation]    Verifica que os feedbacks recebidos exibem badge com o tipo (Positivo/Construtivo).
    [Tags]    feedback    visualizacao
    Given o usuário acessa o módulo de Feedbacks
    Then os cards de feedback exibem badge com o tipo
