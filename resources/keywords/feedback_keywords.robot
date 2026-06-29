*** Settings ***
Library    Browser
Resource   ../variables.robot
Resource   common_keywords.robot

*** Keywords ***
Navegar Para Feedbacks
    Navegar Para Seção    feedbacks    .page-container
    # Garante que a aba Recebidos está ativa (Angular pode reutilizar instância)
    ${aba_ok}=    Run Keyword And Return Status
    ...    Wait For Elements State    button.active:has-text("Recebidos")    visible    2s
    IF    not ${aba_ok}
        Click    button:has-text("Recebidos")
        Wait For Load State    networkidle
    END

Verificar Aba Recebidos Ativa
    Wait For Elements State    button.active:has-text("Recebidos")    visible    ${SHORT_TIMEOUT}

Ir Para Aba Enviar Feedback
    Click    button:has-text("Enviar Feedback")
    Wait For Elements State    .form-container    visible    ${TIMEOUT}

Ir Para Aba Recebidos
    ${ja_ativo}=    Run Keyword And Return Status
    ...    Wait For Elements State    .feedbacks-grid    visible    2s
    IF    not ${ja_ativo}
        Click    button:has-text("Recebidos")
    END
    Wait For Elements State    .feedbacks-grid    visible    ${TIMEOUT}

Selecionar Destinatário
    [Arguments]    ${nome}
    Select Options By    .form-container select    text    ${nome}

Selecionar Tipo Feedback
    [Arguments]    ${tipo}
    Click    input[type="radio"][value="${tipo}"]

Preencher Mensagem Feedback
    [Arguments]    ${mensagem}
    Fill Text    .form-container textarea    ${mensagem}

Enviar Feedback
    # Usa JS click para contornar interceptação de pointer events pelo host Angular
    Evaluate JavaScript    ${None}    () => document.querySelector('.form-container .btn-primary').click()
    Wait For Load State    networkidle

Verificar Sucesso Envio Feedback
    # Sucesso via alert() nativo (auto-descartado); componente retorna à aba Recebidos
    Wait For Elements State    .feedbacks-grid    visible    ${TIMEOUT}

Verificar Feedbacks Recebidos Carregados
    Wait For Elements State    .feedbacks-grid    visible    ${TIMEOUT}

Verificar Empty State Recebidos
    Wait For Elements State    .empty-state    visible    ${TIMEOUT}
    Get Text    .empty-state    contains    nenhum feedback

# ─── BDD Steps ────────────────────────────────────────────────────────────────

o usuário acessa o módulo de Feedbacks
    Navegar Para Feedbacks

as abas de navegação de feedback são exibidas
    Wait For Elements State    .tabs-nav    visible    ${TIMEOUT}

a aba Recebidos está ativa por padrão
    Verificar Aba Recebidos Ativa

a grade de feedbacks recebidos é exibida ou estado vazio é mostrado
    Verificar Feedbacks Recebidos Carregados
    ${tem_feedbacks}=    Run Keyword And Return Status
    ...    Wait For Elements State    .feedback-card >> nth=0    visible    ${TIMEOUT}
    IF    not ${tem_feedbacks}
        Verificar Empty State Recebidos
    END

o usuário navega para a aba Enviar Feedback
    Ir Para Aba Enviar Feedback

o usuário navega para a aba Recebidos
    Ir Para Aba Recebidos

a aba Recebidos é exibida com a grade de feedbacks
    Wait For Elements State    .feedbacks-grid    visible    ${TIMEOUT}

o formulário de envio de feedback é exibido com os campos obrigatórios
    Wait For Elements State    .form-container select                    visible    ${TIMEOUT}
    Wait For Elements State    input[type="radio"][value="Positivo"]     visible    ${SHORT_TIMEOUT}
    Wait For Elements State    input[type="radio"][value="Construtivo"]  visible    ${SHORT_TIMEOUT}
    Wait For Elements State    .form-container textarea                  visible    ${SHORT_TIMEOUT}

o usuário seleciona o primeiro colega disponível como destinatário
    Wait For Elements State    .form-container select    visible    ${TIMEOUT}
    ${count}=    Get Element Count    .form-container select option:not([disabled])
    Skip If    ${count} == 0    Nenhum colega disponível para envio de feedback
    Select Options By    .form-container select    index    1

o usuário seleciona o tipo de feedback "${tipo}"
    Selecionar Tipo Feedback    ${tipo}

o usuário preenche a mensagem "${mensagem}"
    Preencher Mensagem Feedback    ${mensagem}

o usuário envia o feedback
    Enviar Feedback

o feedback é enviado com sucesso
    Verificar Sucesso Envio Feedback

o tipo Construtivo está selecionado
    Get Element States    input[type="radio"][value="Construtivo"]    contains    checked

os cards de feedback exibem badge com o tipo
    ${tem_feedbacks}=    Run Keyword And Return Status
    ...    Wait For Elements State    .feedback-card    visible    ${SHORT_TIMEOUT}
    IF    ${tem_feedbacks}
        Wait For Elements State    .badge    visible    ${SHORT_TIMEOUT}
    ELSE
        Log    Sem feedbacks disponíveis para validar badge — estado vazio aceito.
    END
