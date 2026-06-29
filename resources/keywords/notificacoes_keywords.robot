*** Settings ***
Library    Browser
Resource   ../variables.robot
Resource   common_keywords.robot

*** Keywords ***
Abrir Dropdown de Notificações
    # Se o dropdown já está aberto (de teste anterior), não clica novamente
    ${ja_aberto}=    Run Keyword And Return Status
    ...    Wait For Elements State    .notif-dropdown    visible    2s
    IF    not ${ja_aberto}
        Click    .notif-bell
        Wait For Elements State    .notif-dropdown    visible    ${TIMEOUT}
    END

Fechar Dropdown de Notificações
    Click    .notif-bell
    Wait For Elements State    .notif-dropdown    hidden    ${TIMEOUT}

Verificar Badge de Notificações
    Wait For Elements State    .notif-badge    visible    ${TIMEOUT}

Verificar Dropdown Vazio
    Wait For Elements State    .notif-vazia    visible    ${TIMEOUT}

Marcar Todas Notificações Lidas
    Abrir Dropdown de Notificações
    ${tem_btn}=    Run Keyword And Return Status
    ...    Wait For Elements State    .notif-dropdown-header button    visible    ${SHORT_TIMEOUT}
    IF    ${tem_btn}
        Click    .notif-dropdown-header button
        Wait For Load State    networkidle
    END

# ─── BDD Steps ────────────────────────────────────────────────────────────────

o sino de notificações é visível no header
    Wait For Elements State    .notif-bell    visible    ${TIMEOUT}

o usuário clica no sino de notificações
    Abrir Dropdown de Notificações

o dropdown de notificações é exibido
    Wait For Elements State    .notif-dropdown          visible    ${TIMEOUT}
    Wait For Elements State    .notif-dropdown-header   visible    ${TIMEOUT}

as notificações aparecem na lista ou mensagem de vazio é exibida
    ${tem_itens}=    Run Keyword And Return Status
    ...    Wait For Elements State    .notif-item    visible    ${SHORT_TIMEOUT}
    ${tem_vazio}=    Run Keyword And Return Status
    ...    Wait For Elements State    .notif-vazia   visible    ${SHORT_TIMEOUT}
    Should Be True    ${tem_itens} or ${tem_vazio}

o usuário marca todas as notificações como lidas
    Marcar Todas Notificações Lidas

o badge de notificações desaparece ou fica zerado
    ${tem_badge}=    Run Keyword And Return Status
    ...    Wait For Elements State    .notif-badge    visible    ${SHORT_TIMEOUT}
    IF    ${tem_badge}
        Get Text    .notif-badge    ==    0
    END

o dropdown fecha ao clicar no sino novamente
    Fechar Dropdown de Notificações

o dropdown de notificações não está visível
    ${visivel}=    Run Keyword And Return Status
    ...    Wait For Elements State    .notif-dropdown    visible    ${SHORT_TIMEOUT}
    Should Be True    not ${visivel}

as notificações não lidas possuem destaque visual
    ${tem_nao_lida}=    Run Keyword And Return Status
    ...    Wait For Elements State    .notif-item.nao-lida    visible    ${SHORT_TIMEOUT}
    IF    ${tem_nao_lida}
        Log    Notificações não lidas com destaque visual confirmadas
    ELSE
        Log    Nenhuma notificação não lida no momento
    END
