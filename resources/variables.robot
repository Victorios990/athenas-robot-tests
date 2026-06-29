*** Variables ***
# URLs
${BASE_URL}             http://localhost:4200
${API_URL}              http://localhost:3000/api

# Credenciais de teste
${ADMIN_EMAIL}          admin@athenas.com
${ADMIN_SENHA}          admin123
${USER_EMAIL}           colaborador@athenas.com
${USER_SENHA}           senha123
${SENHA_INVALIDA}       senhaerrada999

# Timeouts
${TIMEOUT}              15s
${SHORT_TIMEOUT}        5s

# Dados de teste - Usuário (realistas)
${NOME_USUARIO_TESTE}      Luísa Fernanda Monteiro
${EMAIL_USUARIO_TESTE}     luisa.monteiro.robot@athenas.com
${SENHA_USUARIO_TESTE}     Athenas@2026
${FUNCAO_USUARIO_TESTE}    Especialista em Qualidade de Software
${AREA_USUARIO_TESTE}      Tecnologia
${CONTATO_USUARIO_TESTE}   (11) 98877-6655

# Dados de teste - PDI (realistas)
${TITULO_PDI_TESTE}        Certificação ISTQB Advanced Level Test Analyst
${DESCRICAO_PDI_TESTE}     Obter a certificação ISTQB AL-TA para aprofundar conhecimentos em técnicas avançadas de análise e projeto de testes, com foco em automação e testes baseados em risco.
${TITULO_PDI_ATUALIZADO}   Certificação ISTQB AL-TA — Concluída e Aprovada
${STATUS_PDI_ATUALIZADO}   Concluído

# Dados de teste - Feedback (realistas)
${MENSAGEM_FEEDBACK}       Excelente atuação na condução da retrospectiva do sprint. Seu preparo trouxe ações concretas que já impactaram positivamente a qualidade das entregas. Continue assim!
${TIPO_FEEDBACK}           Reconhecimento

# Dados de teste - Suporte (realistas)
${ASSUNTO_SUPORTE}         Erro ao exportar relatório consolidado em PDF
${DESCRICAO_SUPORTE}       Ao clicar em "Exportar PDF" na tela de Relatórios, a página trava com indicador de carregamento infinito. O problema ocorre de forma consistente no Chrome 126 e Edge 125. Firefox funciona normalmente. Logs do console indicam erro 500 na chamada GET /api/relatorios/consolidado.

# Dados de teste - Notícias (realistas)
${TITULO_NOTICIA_TESTE}    Athenas integra módulo de OKRs ao ciclo de PDI
${CONTEUDO_NOTICIA_TESTE}  A nova integração permite que os objetivos e resultados-chave (OKRs) definidos pela liderança sejam automaticamente vinculados aos PDIs dos colaboradores, garantindo alinhamento estratégico entre metas individuais e objetivos organizacionais. A funcionalidade estará disponível na próxima sprint.

# Dados de teste - Quiz
${PERGUNTA_QUIZ_TESTE}     O que é Behavior-Driven Development (BDD)?
${OPCAO_QUIZ_CORRETA}      Uma abordagem de desenvolvimento guiada por comportamentos descritos em linguagem natural

# Dados de teste - Físico / IMC (realistas)
${PESO_TESTE}              72
${ALTURA_TESTE}            1.73
${TIPO_ATIVIDADE}          Corrida
${DURACAO_ATIVIDADE}       45
${CALORIAS_ATIVIDADE}      380
${PASSOS_ATIVIDADE}        6800

# Dados de teste - Cursos (realistas)
${TITULO_CURSO_TESTE}      Engenharia de Qualidade com Robot Framework e Cypress
${DESCRICAO_CURSO_TESTE}   Domine as principais ferramentas de automação de testes: Robot Framework com Browser Library, Cypress 13 com POM e Playwright. Inclui boas práticas de CI/CD, relatórios e métricas de cobertura.
${CATEGORIA_CURSO_TESTE}   Qualidade
${NIVEL_CURSO_TESTE}       Intermediário
${CARGA_CURSO_TESTE}       16

# Dados de teste - Equilíbrio (notas realistas para profissional ativo)
${NOTA_TRABALHO}           7
${NOTA_FAMILIA}            8
${NOTA_SAUDE}              6
${NOTA_LAZER}              5
${NOTA_FINANCEIRO}         7
${NOTA_DESENVOLVIMENTO}    9
${NOTA_RELACIONAMENTOS}    8
${NOTA_PROPOSITO}          8
${NOTA_EQUILIBRIO}         7

# Navegadores
${BROWSER}              chromium
${HEADLESS}             False
