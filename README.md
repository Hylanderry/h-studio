<div align="center">

# H-Studio

### Estúdio Local Completo para Criação, Clonagem de Estilos, Esteira de Produção e Publicação Multi-Plataforma

<p align="center">
  <img src="https://img.shields.io/badge/license-Proprietary-red.svg" alt="License" />
  <img src="https://img.shields.io/badge/version-v0.0.1%20Pr%C3%A9--Alpha-18181B.svg" alt="Version" />
  <img src="https://img.shields.io/badge/runtime-Node.js%2022%20%2B%20SQLite-111114.svg" alt="Runtime" />
  <img src="https://img.shields.io/badge/security-AES--256--GCM%20%2B%20SHA--256-09090B.svg" alt="Security" />
  <img src="https://img.shields.io/badge/ui-Glassmorphism%20Dark%20%26%20Light-3B82F6.svg" alt="UI" />
</p>

<p align="center">
  <a href="#download-direto">Download</a> •
  <a href="#visão-geral">Visão Geral</a> •
  <a href="#arquitetura">Arquitetura</a> •
  <a href="#instalação-rápida">Instalação</a> •
  <a href="#privacidade-e-segurança">Segurança</a> •
  <a href="#licença">Licença</a>
</p>

<p align="center">
  <a href="https://github.com/Hylanderry/h-studio/releases/latest/download/H-Studio-v0.0.1.zip">
    <img src="https://img.shields.io/badge/⬇_Baixar_H--Studio_v0.0.1-ZIP_Direto-2563EB?style=for-the-badge" alt="Baixar H-Studio v0.0.1" height="40" />
  </a>
  &nbsp;
  <a href="https://botapix.com/s/hylander">
    <img src="https://img.shields.io/badge/☕_Doar-Botapix-FF813F?style=for-the-badge&logo=buy-me-a-coffee&logoColor=white" alt="Doar via Botapix" height="40" />
  </a>
</p>

</div>

---

## Download Direto

- **[Baixar H-Studio-v0.0.1.zip (Clique Único)](https://github.com/Hylanderry/h-studio/releases/latest/download/H-Studio-v0.0.1.zip)** — extraia o ZIP em uma pasta local e execute `INSTALAR-HSTUDIO.ps1` → `INICIAR-HSTUDIO.ps1`.
- Todas as credenciais, chaves de API, canais, estilos clonados e vídeos finais ficam **100% no seu computador**.

---

## Visão Geral

O **H-Studio** é um estúdio local full-stack projetado para criadores e operações de múltiplos canais de vídeo que precisam de velocidade, organização isolada por canal, clonagem de estilos visuais sob demanda e publicação multi-plataforma sem depender de assinaturas engessadas.

### Destaques

- **Gestão Multi-Canal 100% Isolada** — cada canal possui pastas dedicadas (`0-marcas/<canal>/`, `6-prontos/<canal>/`, `painel/canais/<canal>/`), arquivo único `.env`, avatar e explorador de arquivos próprio.
- **Biblioteca Privada sob Demanda** — o H-Studio não distribui estilos públicos genéricos; ao enviar de 1 a 20 links de referência, o motor local (`yt-dlp` + `FFmpeg`) baixa vídeos, capas, áudios e frames e cria sua biblioteca particular em `4-estilos/<estilo>/`.
- **Esteira de Produção em 5 Etapas** — fluxo estruturado (*Roteiro → Voz → Edição → Render → Thumbnail*) gravando artefatos reais em disco e sincronizando em tempo real com a fila de agendados e uploads.
- **Uploads & SEO Individual por Plataforma** — edição de título, descrição, tags e agendamento para **YouTube, TikTok, Instagram, Facebook e Threads** com visualização em grade (`3×`, `4×`, `5×` e Empilhado) e player integrado.
- **Integrações Reais de Produção:**
  - **Zernio Multi-Conta** — conecte múltiplas contas (grátis ou Pro) por canal sem travar no limite de 2 redes.
  - **YouTube Data API v3 (OAuth)** — Dashboard de Analytics, Outliers filtrados pelo nicho e suporte até 100 canais vinculados.
  - **Pool ElevenLabs (até 10 contas)** — rotação otimizada entre contas com saldo exato em tempo real na barra superior.
  - **OpenVerse API** — busca gratuita de SFX e imagens CC0 integrada no backend.
- **Interface Glassmorphism Monocromática (Preto & Branco)** — 4 níveis de profundidade (`surface-1` a `surface-inset`), fundo ASCII interativo contínuo (com paleta Rainbow), barra lateral com Pin/Hover suave, skeletons dedicados por página e prefetch instantâneo de rotas.

---

## Arquitetura

```text
┌───────────────────────────────────────────────────────────────────┐
│                    H-Studio Local (127.0.0.1:8000)                │
│  ┌──────────────────────────┐    ┌─────────────────────────────┐ │
│  │  Frontend Compilado      │◄──►│  Core Runtime (Node 22)     │ │
│  │  painel/frontend-dist/   │    │  painel/app/core.bin        │ │
│  │  (Glassmorphism + ASCII) │    │  (AES-256-GCM + SHA-256)    │ │
│  └──────────────────────────┘    └──────────────┬──────────────┘ │
└─────────────────────────────────────────────────┼────────────────┘
                                                  │
        ┌─────────────────────┬───────────────────┼────────────────┐
        ▼                     ▼                   ▼                ▼
┌───────────────┐   ┌─────────────────┐   ┌─────────────┐   ┌────────────┐
│ SQLite Local  │   │ yt-dlp + FFmpeg │   │ APIs Reais  │   │ Ponte Local│
│ painel/dados/ │   │ 4-estilos/      │   │ Zernio / YT │   │ /api/agent │
│ (WAL nativo)  │   │ (Biblioteca     │   │ ElevenLabs  │   │ /bridge    │
│               │   │  Privada)       │   │ OpenVerse   │   │            │
└───────────────┘   └─────────────────┘   └─────────────┘   └────────────┘
```

### Stack Técnica

| Camada | Tecnologia |
|---|---|
| **Interface** | React 18 + Vite 5 + Tailwind CSS + Framer Motion + Radix UI |
| **Runtime Local** | Node.js 22+ (módulos nativos `node:http`, `node:sqlite`, `node:crypto`) |
| **Banco de Dados** | SQLite nativo em modo WAL (`painel/dados/painel.db`) |
| **Mídia & Clonagem** | `yt-dlp` + `FFmpeg` / `FFprobe` |
| **Integrações** | Zernio API, YouTube Data API v3, ElevenLabs Pool, OpenVerse API |
| **Proteção** | Payload `AES-256-GCM` + verificação de integridade `SHA-256` em runtime |

---

## Instalação Rápida

### Pré-requisitos
- Windows 10/11 (PowerShell)
- Node.js 22+ (instalado automaticamente pelo script se ausente)

### Passo a passo (2 comandos)

```powershell
# 1. Instalar dependências locais (Node.js, yt-dlp, FFmpeg, uv) e criar pastas
powershell -ExecutionPolicy Bypass -File .\INSTALAR-HSTUDIO.ps1

# 2. Iniciar o H-Studio em http://127.0.0.1:8000
powershell -ExecutionPolicy Bypass -File .\INICIAR-HSTUDIO.ps1
```

Abra **`http://127.0.0.1:8000`** no navegador e siga o assistente de criação do primeiro canal. Para detalhes completos de configuração inicial, consulte [INSTALACAO.md](INSTALACAO.md).

---

## Privacidade e Segurança

- **Zero telemetria e zero envio de chaves para terceiros:** `.env`, `client_secret.json`, `painel/dados/`, `painel/canais/`, `0-marcas/`, `2-minha-voz/`, `4-estilos/*` e `6-prontos/` ficam apenas na sua máquina e bloqueados pelo `.gitignore`.
- **Núcleo protegido:** `painel/app/` e `painel/frontend-dist/` são validados byte a byte contra `painel/app/integrity.json` (`SHA-256`) a cada inicialização.

---

## Licença

Copyright © 2026 **Hylanderry / H-Studio**. Todos os direitos reservados (*Proprietary — All Rights Reserved*).  
Consulte [LICENSE](LICENSE) para os termos completos. Modificação, descompilação, engenharia reversa ou redistribuição não autorizada do núcleo protegido são proibidas.

<div align="center">
  <br />
  <a href="https://botapix.com/s/hylander">
    <img src="https://img.shields.io/badge/Apoie_o_projeto_via_PIX-Botapix-FF813F?style=for-the-badge&logo=buy-me-a-coffee&logoColor=white" alt="Apoie via Botapix" />
  </a>
</div>
