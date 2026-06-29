# DEF-001 — Uso indevido de `Exit For Loop If` dentro de loop `WHILE`

## Informações Gerais

| Campo           | Detalhe                                          |
|-----------------|--------------------------------------------------|
| ID              | DEF-001                                          |
| Severidade      | Alta                                             |
| Prioridade      | Alta                                             |
| Status          | Resolvido — 2026-06-18                           |
| Módulo          | Quiz                                             |
| Arquivo         | `tests/robot/resources/keywords/quiz_keywords.robot` |
| Keyword afetada | `Responder Todas As Perguntas`                   |
| Ambiente        | Local — http://localhost:4200 (Angular 17+)      |
| Usuário de teste| admin@athenas.com                                |
| Branch          | update_news_quiz                                 |
| Reportado por   | QA Sênior                                        |
| Data            | 2026-06-18                                       |

---

## Descrição

A keyword `Responder Todas As Perguntas` utiliza `Exit For Loop If` dentro de um bloco `WHILE`. Esse keyword foi projetado exclusivamente para loops `FOR` no Robot Framework. A partir da versão 5, loops `WHILE` exigem o uso da construção nativa `IF / BREAK` para interromper a iteração.

O comportamento atual pode causar erro em runtime (`Invalid usage of 'Exit For Loop If'`) ou, dependendo da versão instalada, encerrar o loop de forma inconsistente, tornando os testes CT-038 e CT-039 não confiáveis.

---

## Código com defeito

```robot
# tests/robot/resources/keywords/quiz_keywords.robot (linha 37–44)
Responder Todas As Perguntas
    ${quantidade}=    Get Element Count    .btn-opcao   # variável declarada e nunca usada
    WHILE    True
        ${finalizado}=    Run Keyword And Return Status
        ...    Wait For Elements State    .card-resultado    visible    ${SHORT_TIMEOUT}
        Exit For Loop If    ${finalizado}              # ← DEFEITO: keyword exclusiva de FOR
        Selecionar Primeira Opção
        Avançar Para Próxima Pergunta
    END
```

---

## Passo a Passo para Reproduzir

1. Garantir que o backend e o frontend estão rodando:
   ```
   http://localhost:3000
   http://localhost:4200
   ```
2. Garantir que existem perguntas cadastradas no banco (endpoint `GET /api/quiz`).
3. Executar a suite de quiz:
   ```bash
   robot tests/robot/tests/05_quiz_tests.robot
   ```
4. Observar a execução do CT-038 — `Completar Quiz e Ver Tela de Resultado`.

---

## Resultado Atual

```
KEYWORD  Responder Todas As Perguntas
  FOR loop control keyword cannot be used in WHILE loops.
  Exit For Loop If
```
Erro em runtime ou comportamento indeterminado ao tentar sair do loop `WHILE`.

---

## Resultado Esperado

A keyword deve iterar pelas perguntas do quiz, respondendo cada uma delas, até que a tela de resultado (`.card-resultado`) seja exibida, encerrando o loop de forma controlada sem erros.

---

## Observações

- A variável `${quantidade}=    Get Element Count    .btn-opcao` na linha acima do `WHILE` é declarada mas nunca utilizada — pode ser removida como limpeza adicional.
- Testes impactados: **CT-038** e **CT-039** (ambos chamam `Responder Todas As Perguntas`).
- Correção: substituir `Exit For Loop If    ${finalizado}` pela construção `IF    ${finalizado}    BREAK    END`.
