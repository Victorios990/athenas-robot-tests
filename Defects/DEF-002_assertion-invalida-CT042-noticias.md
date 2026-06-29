# DEF-002 — Operador de assertion inválido `*` no CT-042 (Notícias)

## Informações Gerais

| Campo           | Detalhe                                                  |
|-----------------|----------------------------------------------------------|
| ID              | DEF-002                                                  |
| Severidade      | Alta                                                     |
| Prioridade      | Alta                                                     |
| Status          | Resolvido — 2026-06-18                                   |
| Módulo          | Notícias                                                 |
| Arquivo         | `tests/robot/tests/06_noticias_suporte_tests.robot`      |
| Caso de teste   | CT-042 — Notícias Carregam a Partir da API               |
| Ambiente        | Local — http://localhost:4200 (Angular 17+)              |
| Usuário de teste| admin@athenas.com                                        |
| Branch          | update_news_quiz                                         |
| Reportado por   | QA Sênior                                                |
| Data            | 2026-06-18                                               |

---

## Descrição

O CT-042 utiliza a keyword `Get Text` da Browser Library com o operador de assertion `*` e um comentário inline `#conteúdo existe` como quarto argumento. O operador `*` **não é válido** na Browser Library do Robot Framework.

Os operadores aceitos são: `equal` / `==`, `not equal` / `!=`, `contains` / `*=`, `starts with` / `^=`, `ends with` / `$=`, `matches` / `$`, `validate`.

Ao passar `*` como operador, a keyword lança `ValueError: Unsupported assertion operator '*'` e o texto `#conteúdo existe` é interpretado como valor esperado (não como comentário Robot Framework, pois está embutido dentro da chamada), tornando o teste inválido.

---

## Código com defeito

```robot
# tests/robot/tests/06_noticias_suporte_tests.robot (linhas 44–51)
CT-042 - Notícias Carregam a Partir da API
    ...
    IF    ${tem_noticias}
        Get Text    .lista-noticias    *    #conteúdo existe    # ← DEFEITO
    ELSE
        Wait For Elements State    .empty-state    visible    ${TIMEOUT}
        Get Text    .empty-state    contains    Nenhuma notícia
    END
```

---

## Passo a Passo para Reproduzir

1. Garantir que o backend e o frontend estão rodando:
   ```
   http://localhost:3000
   http://localhost:4200
   ```
2. Garantir que existem notícias cadastradas no banco (endpoint `GET /api/noticias` retorna lista não vazia).
3. Executar o caso de teste isolado:
   ```bash
   robot --test "CT-042*" tests/robot/tests/06_noticias_suporte_tests.robot
   ```
4. Observar a falha na chamada `Get Text`.

---

## Resultado Atual

```
KEYWORD  Get Text    .lista-noticias    *    #conteúdo existe
  ValueError: Unsupported assertion operator: *
  CT-042 — FAIL
```

---

## Resultado Esperado

Quando `${tem_noticias}` for `True`, o teste deve verificar que a lista de notícias contém ao menos um card (`.noticia-card`) visível, sem erros de assertion.

---

## Observações

- A intenção do código era apenas confirmar que há conteúdo no elemento, sem validar o texto exato.
- Correção sugerida: substituir a linha inválida por `Get Element Count    .noticia-card    greater than    0` ou equivalente.
- Impacto: quando o banco possui notícias cadastradas, o CT-042 sempre falhará, gerando falso negativo.
