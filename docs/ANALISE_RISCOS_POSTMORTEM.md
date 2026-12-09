# Analise de Riscos e Relatorio Post-Mortem (A3)

## 1. Matriz Simplificada de Analise de Riscos

| Risco | Impacto | Probabilidade | Mitigacao Adotada |
| :--- | :--- | :--- | :--- |
| Vulnerabilidades em dependencias Java ou imagem base | Alto | Media | Scan automatizado com Trivy (SAST e Container Scan) no pipeline DevSecOps |
| Vazamento de credenciais no repositorio | Critico | Baixa | Variaveis externalizadas (.env / GitHub Secrets) + scan de secrets no Trivy |
| Indisponibilidade silenciosa da API | Alto | Media | Endpoint /health, healthcheck no Docker Compose e alertas/metricas no Grafana |
| Deploy de versao com defeito em producao | Alto | Media | Versionamento semantico (SemVer) e procedimento documentado de Rollback |

## 2. Relatorio Simplificado de Post-Mortem

- **Incidente:** Endpoint `/health` retornando erro `404 Not Found` durante a fase A2.
- **Causa Raiz:** O arquivo `HealthController.java` foi criado inicialmente no pacote `com.example.taskmanager.controller`, fora do pacote base `com.taskmanager` escaneado pelo Spring Boot.
- **Deteccao:** Identificado na revisao de Pull Request e validacao de rota antes da release final.
- **Resolucao:** Movimentacao do controller para `src/main/java/com/taskmanager/controller/HealthController.java` e ajuste da declaracao `package com.taskmanager.controller;`.
- **Licoes Aprendidas:** Validar endpoints no pipeline de CI e monitorar taxa de erros HTTP 4xx/5xx em tempo real no dashboard do Grafana.
