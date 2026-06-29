# Testes Automatizados — Robot Framework

## Pré-requisitos

```bash
# Python 3.8+
pip install -r requirements.txt

# Inicializar o Browser (Playwright interno do Robot Framework Browser)
rfbrowser init
```

## Estrutura

```
robot/
├── requirements.txt            # Dependências Python
├── resources/
│   ├── variables.robot         # Variáveis globais (URLs, credenciais, dados de teste)
│   └── keywords/
│       ├── common_keywords.robot    # Keywords compartilhadas (login, navegação)
│       ├── login_keywords.robot
│       ├── usuarios_keywords.robot
│       ├── pdi_keywords.robot
│       ├── feedback_keywords.robot
│       └── quiz_keywords.robot
└── tests/
    ├── 01_login_tests.robot         # CT-001 a CT-009
    ├── 02_usuarios_tests.robot      # CT-010 a CT-017
    ├── 03_pdi_tests.robot           # CT-018 a CT-025
    ├── 04_feedback_tests.robot      # CT-026 a CT-032
    ├── 05_quiz_tests.robot          # CT-033 a CT-040
    ├── 06_noticias_suporte_tests.robot  # CT-041 a CT-050
    └── 07_regressao_e2e_tests.robot # CT-E2E-001 a CT-E2E-004
```

## Como Executar

> **Antes de rodar:** Certifique-se que o backend (`npm start` em `athenasAPP/backend`) e o frontend (`ng serve` em `athenasAPP/frontend`) estão rodando.

### Todos os testes
```bash
robot --outputdir ../../test-results/robot tests/
```

### Por suite
```bash
robot tests/01_login_tests.robot
robot tests/02_usuarios_tests.robot
robot tests/03_pdi_tests.robot
```

### Por tag
```bash
# Apenas smoke tests
robot --include smoke tests/

# Apenas testes de regressão
robot --include regressao tests/

# Apenas testes negativos
robot --include negativo tests/

# Excluir testes lentos (E2E)
robot --exclude e2e tests/
```

### Modo headless (para CI/CD)
```bash
robot --variable HEADLESS:True --outputdir ../../test-results/robot tests/
```

### Com relatório HTML
```bash
robot --outputdir ../../test-results/robot tests/
# Abre o relatório:
open ../../test-results/robot/report.html
```

## Tags Disponíveis

| Tag           | Descrição                                        |
|---------------|--------------------------------------------------|
| `smoke`       | Testes críticos de fumaça (roda em todo deploy)  |
| `regressao`   | Regressão completa dos fluxos principais         |
| `negativo`    | Cenários de erro e validação                     |
| `validacao`   | Testes de regras de negócio e campos             |
| `crud`        | Operações de criação, edição e exclusão          |
| `navegacao`   | Navegação entre telas e módulos                  |
| `usabilidade` | Comportamento visual e UX                        |
| `seguranca`   | Testes de proteção de rotas e sessão             |
| `e2e`         | Jornadas completas de ponta a ponta              |
| `login`       | Específicos do módulo de autenticação            |
| `pdi`         | Específicos do módulo de PDI                     |
| `usuarios`    | Específicos do módulo de Usuários                |
| `feedback`    | Específicos do módulo de Feedbacks               |
| `quiz`        | Específicos do módulo de Quiz                    |
| `suporte`     | Específicos do módulo de Suporte                 |
| `noticias`    | Específicos do módulo de Notícias                |

## Configuração de Credenciais

Edite `resources/variables.robot`:

```robot
${ADMIN_EMAIL}    admin@athenas.com
${ADMIN_SENHA}    admin123
```

## Cobertura de Testes

| Módulo      | Casos | Tipos cobertos                          |
|-------------|-------|-----------------------------------------|
| Login       | 9     | Smoke, negativo, segurança, usabilidade |
| Usuários    | 8     | CRUD, busca, validação, negativo        |
| PDI         | 8     | CRUD, status, validação                 |
| Feedbacks   | 7     | Abas, CRUD, visualização                |
| Quiz        | 8     | Fluxo completo, validação, reinício     |
| Notícias    | 4     | Listagem, card, loading                 |
| Suporte     | 6     | CRUD, validação, negativo               |
| E2E         | 4     | Jornadas completas, regressão           |
| **Total**   | **54**| —                                       |
