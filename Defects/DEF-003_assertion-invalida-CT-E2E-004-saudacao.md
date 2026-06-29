# DEF-003 — Operador de assertion inválido `*` no CT-E2E-004 (Saudação do Usuário)

## Informações Gerais

| Campo           | Detalhe                                                  |
|-----------------|----------------------------------------------------------|
| ID              | DEF-003                                                  |
| Severidade      | Alta                                                     |
| Prioridade      | Alta                                                     |
| Status          | Resolvido — 2026-06-18                                   |
| Módulo          | Dashboard — Header                                       |
| Arquivo         | `tests/robot/tests/07_regressao_e2e_tests.robot`         |
| Caso de teste   | CT-E2E-004 — Saudação do Usuário Logado é Exibida no Header |
| Ambiente        | Local — http://localhost:4200 (Angular 17+)              |
| Usuário de teste| admin@athenas.com                                        |
| Branch          | update_news_quiz                                         |
| Reportado por   | QA Sênior                                                |
| Data            | 2026-06-18                                               |

---

## Descrição

O CT-E2E-004 usa `Get Text` com `*` como operador de assertion e um comentário inline como valor esperado — mesmo padrão do DEF-002. A Browser Library não reconhece `*` como operador válido e lança exceção em runtime, invalidando o único caso de teste que valida a presença do nome do usuário no header do dashboard.

O HTML alvo é:

```html
<!-- dashboard.component.html -->
<span class="user-greeting" *ngIf="currentUser">
  Olá, <strong>{{ currentUser?.nome }}</strong>
  <span class="badge-admin" *ngIf="currentUser?.perfil === 'ADMIN'">(ADMIN)</span>
</span>
```

---

## Código com defeito

```robot
# tests/robot/tests/07_regressao_e2e_tests.robot (linhas 116–117)
CT-E2E-004 - Saudação do Usuário Logado é Exibida no Header
    ...
    Wait For Elements State    .user-greeting    visible    ${TIMEOUT}
    Get Text    .user-greeting    *    #texto presente — nome do usuário    # ← DEFEITO
```

---

## Passo a Passo para Reproduzir

1. Garantir que o backend e o frontend estão rodando:
   ```
   http://localhost:3000
   http://localhost:4200
   ```
2. Executar o caso de teste isolado:
   ```bash
   robot --test "CT-E2E-004*" tests/robot/tests/07_regressao_e2e_tests.robot
   ```
3. Observar a falha na chamada `Get Text`.

---

## Resultado Atual

```
KEYWORD  Get Text    .user-greeting    *    #texto presente — nome do usuário
  ValueError: Unsupported assertion operator: *
  CT-E2E-004 — FAIL
```

---

## Resultado Esperado

Após o login com `admin@athenas.com`, o elemento `.user-greeting` deve estar visível e conter o texto `"Olá,"` (saudação padrão do dashboard). O teste deve passar confirmando que o nome do usuário logado é exibido no header.

---

## Observações

- Defect de mesma natureza que o DEF-002 — ambos usam `*` como operador inválido.
- Correção sugerida: substituir a linha por `Get Text    .user-greeting    contains    Olá,`, que valida a saudação exibida para qualquer usuário autenticado.
- Este é um caso de regressão E2E crítico (suite `07`) — sua falha sistemática remove cobertura de um cenário de verificação pós-login.
- Impacto: qualquer execução da suite `07_regressao_e2e_tests.robot` sempre terminará com CT-E2E-004 como FAIL, mesmo que o comportamento da aplicação esteja correto.
