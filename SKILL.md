---
name: h-studio
description: Instala, inicia e opera o H-Studio em localhost (http://127.0.0.1:8000) com ponte em tempo real para criar canais, processar referências/clonagem de estilos, corrigir erros de ambiente e gerar vídeos.
---

# H-Studio — Guia de Operação & Ponte em Tempo Real

## 1. Fronteira de Permissão (Obrigatória)
- **NÚCLEO TRAVADO (NÃO MODIFICAR):** `painel/app/` e `painel/frontend-dist/` são licenciados (*All Rights Reserved*) e protegidos por selo `SHA-256`. Nunca edite, descompile, descriptografe ou tente fazer engenharia reversa na dashboard.
- **ÁREA ABERTA (100% LIBERADA):** atuar livremente para instalar/reparar dependências locais, corrigir erros de renderização/áudio/legenda/ambiente, criar canais (`0-marcas/<canal>/`), processar referências enviadas pelo painel (`4-estilos/<estilo>/`) e gerar vídeos finais (`6-prontos/<canal>/`).

## 2. Primeira Instalação
1. Siga `INSTALACAO.md` fazendo as 5 perguntas iniciais.
2. Execute `.\INSTALAR-HSTUDIO.ps1` e depois suba o painel com `.\INICIAR-HSTUDIO.ps1`.
3. Confirme `GET http://127.0.0.1:8000/api/health` e abra `http://127.0.0.1:8000`.

## 3. Ponte em Tempo Real (`localhost:8000`)
- **Ler tarefas pendentes:** `GET http://127.0.0.1:8000/api/agent/bridge` (ou `painel/ponte-ia/fila-ia.json`).
- **Enviar tarefa:** `POST http://127.0.0.1:8000/api/agent/bridge/enqueue`.
- **Responder conclusão/status:** `POST http://127.0.0.1:8000/api/agent/bridge/reply`.
