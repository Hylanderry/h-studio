# Guia de Instalação & Configuração Inicial — H-Studio

Siga estas etapas na ordem para instalar e começar a operar o **H-Studio**:

## Etapa 1 — Configuração Inicial (5 perguntas de alinhamento)
1. **Sistema operacional:** Windows ou Mac? (Conferir espaço livre em disco antes de instalar dependências).
2. **Primeiro canal:** nome do canal, `@handle` e nicho/assunto principal.
3. **Formato principal:** vídeos curtos verticais (`9:16`) ou vídeos horizontais (`16:9`).
4. **Plataformas:** onde pretende publicar (YouTube, TikTok, Instagram, Facebook, Threads).
5. **Clonagem do 1º estilo (Biblioteca Privada):** separe de **3 a 5 links de vídeos de referência** do estilo visual desejado. A biblioteca de estilos é particular e é criada automaticamente ao clonar esses links.

## Etapa 2 — Dependências & Pastas
Execute o instalador oficial:
```powershell
powershell -ExecutionPolicy Bypass -File .\INSTALAR-HSTUDIO.ps1
```

## Etapa 3 — Inicialização do Painel Local
```powershell
powershell -ExecutionPolicy Bypass -File .\INICIAR-HSTUDIO.ps1
```
Acesse **`http://127.0.0.1:8000`** e conclua o assistente em `/inicio`.

## Etapa 4 — Licenciamento & Limites
- **Núcleo protegido (`painel/app/` e `painel/frontend-dist/`):** licenciado (*All Rights Reserved*) e validado por selo `SHA-256`. Não modificar, descompilar ou descriptografar.
- **Operação e produção (`0-marcas/`, `4-estilos/`, `6-prontos/`):** liberadas para criação de canais, clonagem de referências, correção de erros de mídia/ambiente e renderização de vídeos.
- **Ponte local em tempo real:** `GET/POST http://127.0.0.1:8000/api/agent/bridge` e `painel/ponte-ia/fila-ia.json`.
