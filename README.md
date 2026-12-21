# H-Studio (`v0.0.1 · Pré-Alpha`)

Estúdio local completo para criação, clonagem de estilos próprios, esteira de produção, agendamento e publicação multi-plataforma de canais de vídeo.

### Download Direto (1 clique)
- **[Baixar H-Studio-v0.0.1.zip](https://github.com/Hylanderry/h-studio/releases/latest/download/H-Studio-v0.0.1.zip)** — extraia o ZIP e rode `INSTALAR-HSTUDIO.ps1` → `INICIAR-HSTUDIO.ps1`.

> **Licença Proprietária (All Rights Reserved):** consulte [LICENSE](LICENSE). O núcleo do software é distribuído compilado, criptografado (`AES-256-GCM`) e protegido por selo de integridade `SHA-256`. Alterações no núcleo do aplicativo não são permitidas.

---

## Principais Recursos
- **Gestão Multi-Canal Isolada:** cada canal possui pasta própria (`0-marcas/<canal>/`, `6-prontos/<canal>/`, `painel/canais/<canal>/`), arquivo único `.env` e biblioteca privada de arquivos.
- **Biblioteca Privada sob Demanda:** ao clonar um estilo de referência (1 a 20 links via `yt-dlp` + `FFmpeg`), sua biblioteca particular em `4-estilos/<estilo>/` é criada e importada automaticamente.
- **Integrações Reais:**
  - **Zernio:** múltiplas contas (grátis ou Pro) por canal com publicação multi-plataforma.
  - **YouTube Data API v3 (OAuth):** Analytics, Outliers do nicho e vinculação de até 100 canais.
  - **ElevenLabs:** pool de até 10 contas com rotação otimizada e saldo em tempo real na barra superior.
  - **OpenVerse API:** busca gratuita de SFX e imagens CC0.
- **Interface Glassmorphism Monocromática (Preto & Branco)** com fundo ASCII interativo, skeletons dedicados por página e navegação instantânea.

---

## Instalação Rápida (Windows)
1. Instale as dependências locais (`Node.js 22+`, `yt-dlp`, `FFmpeg`, `uv`):
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\INSTALAR-HSTUDIO.ps1
   ```
2. Inicie o H-Studio:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\INICIAR-HSTUDIO.ps1
   ```
3. Abra no navegador: **`http://127.0.0.1:8000`**

Consulte o guia passo a passo completo em [INSTALACAO.md](INSTALACAO.md).

---

## Privacidade & Segurança
Credenciais, chaves de API (`.env`, `client_secret.json`), banco de dados local (`painel/dados/`), canais (`0-marcas/`), voz (`2-minha-voz/`) e vídeos finais (`6-prontos/`) ficam **100% no seu computador** e bloqueados pelo `.gitignore`.
