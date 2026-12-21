# Esquema Completo de Estilos — Prisma Studio (`4-estilos/`)

O sistema de estilos do **Prisma Studio** separa **identidade do canal (`0-marcas/<canal>/`)** de **linguagem audiovisual reutilizável (`4-estilos/<estilo>/`)**, alimentado pelo **Cérebro de Padrões (`4-estilos/_cerebro-padroes/`)**.

> **Regra obrigatória de nomenclatura limpa:** a biblioteca de estilos usa **exclusivamente nomes técnicos/descritivos de formato** — **nunca** incluir nomes de youtubers, criadores ou canais de terceiros nas pastas, tabelas ou manuais de estilo.

---

## 1. Biblioteca de Estilos Ativos

| Estilo (Nome Técnico) | Pasta | Tipo & Formato | Usado por / Indicado para | Base de Padrões Destrinchada |
|---|---|---|---|---|
| **Explicador 3D Tático** *(Diorama Low-Poly & Cadeia Problema→Solução)* | `4-estilos/explicador-3d-tatico/` | Explicador 3D / Sistemas, Economia & Ciência (`9:16`, 60 fps, `55–170s`) | **`Why It Works` (EUA / Tier-1)** e novos canais explicadores 3D | 2 vídeos completos + 9 capas (`referencias/ref-destrinchadas/` + `miniaturas/folha-miniaturas.jpg`) |
| **Terror Narrativo Noturno 2D** | `4-estilos/terror-depois-das-onze/` | Animação 2D / Ilustração Plana Noturna & Terror (`9:16`, 60 fps, `42–55s`, **sem 3D**) | **`Depois das Onze TV`** (`0-marcas/depois-das-onze/`) | Estudo visual 2D (`estilo.md` + `folha.jpg`) |
| **Comentário Meme Viral** *(Cartões de Estúdio + Memes Dinâmicos)* | `4-estilos/comentario-meme-viral/` | Comentário / Cultura Pop / Games / Polêmicas (`9:16`, 60 fps, `45–60s`) | **`Nikolay`** (`0-marcas/nikolay/`) e **`Hylanderry`** (`0-marcas/hylanderry/`) | 13 vídeos destrinchados + banco de memes/SFX/trilhas (`referencias/ref-destrinchadas/` + `memes-pack/`) |
| **Motion Cinematográfico Dark** *(Palco Reflexivo + Tipografia Editorial)* | `4-estilos/motion-empresarial-nicolas/` | Motion Graphics Dark / Negócios & Autoridade (`9:16`, 60 fps) | **`Nicolas Ackley`** (`0-marcas/nicolas-ackley/`) | 18 filmes de estúdio/motion + 15 SFX reais + 5 trilhas comerciais (`estilo.md` + `estilo-trax-penin.md`) |
| **Opinião Editorial Longo** *(Dossiê Investigativo + Provas + Memes)* | `4-estilos/opiniao-editorial-longo/` | Vídeo Longo de Opinião / Polêmicas / Cultura Internet (`16:9`, 8–20+ min, `-14,5 LUFS`) | **Vídeos longos do `Nikolay`** e futuros canais de opinião 16:9 | 1 vídeo completo de 50,35 min (302 quadros, 474 cortes, áudio 5 bandas, SFX e transcrição) + 16 capas (`estilo.md` + `miniatura.md` + `folha.jpg`) |
| **Animação Fantasia Sombria Cinematográfica** *(Anime 2D Dark Fantasy + Combate em 5 Atos)* | `4-estilos/animacao-fantasia-sombria/` | Animação 2D Cinematográfica / Dark Fantasy & Soulslike (`16:9`, 24 fps, `35–55 s`, `-14 LUFS`) | **Animações estilo Elden Ring / Dark Fantasy** (Reels, Shorts e YouTube) | 1 vídeo completo (`44,8 s`, `16` planos, paleta medida, áudio 5 bandas e 45 quadros em 2 folhas) + contexto de 5 Reels virais (`estilo.md` + `folha.jpg`) |

### Canais com Motor Visual Próprio em `0-marcas/`
- **`0-marcas/zero-frame/`**: Curtas animados minimalistas cinematográficos em `16:9` (motor dedicado em `0-marcas/zero-frame/motor/`).
- **`0-marcas/why-it-works/`**: Identidade visual e pauta em inglês (`en-US` Tier-1), agora acoplável diretamente ao estilo **`4-estilos/explicador-3d-tatico/`**.

---

## 2. Anatomia Padrão de Qualquer Estilo no Prisma Studio

Todo estilo em `4-estilos/<nome-do-estilo>/` segue a mesma estrutura limpa, modular e comercial:

```text
4-estilos/<nome-do-estilo>/
├── estilo.md                   # Regras completas: ritmo, visual, legenda, som, gancho, final e "não copiar"
├── folha.jpg                   # Folha de contato visual de referência rápida
├── padroes-aprendidos.json     # DNA quantitativo gerado automaticamente pelo módulo de auto-aprendizado
├── RELATORIO-PADROES.md        # Padrões medidos e checklist de auditoria
├── referencias/                # Vídeos-exemplo (2 a 5+ baixados via yt-dlp com nomes técnicos neutros)
│   ├── miniaturas/             # TODAS as thumbnails baixadas + folha-miniaturas.jpg + indice.md
│   └── ref-destrinchadas/      # Estudo individual frame a frame + áudio separado + SFX + pausas
│       ├── INDICE-GERAL.md
│       └── <slug-neutro>/
│           ├── folhas/         # 1 quadro/s
│           ├── rajadas/        # 8 fps no gancho, meio/transições e clímax
│           ├── audio/          # Áudio completo + separação voz vs música/SFX + análise espectral
│           ├── cortes.txt      # Tempos de corte exatos
│           ├── fala.json       # Transcrição palavra a palavra
│           ├── pausas.json     # Distribuição de pausas humanizadas
│           ├── som.txt         # Leitura Earshot / loudness
│           └── resumo.md       # Ficha técnica + transcrição + achados
├── sfx-assinatura/             # Efeitos sonoros do estilo
├── trilhas/                    # Trilhas por ato
├── ponte-assinatura/           # Vinheta/ponte fixa do estilo (quando houver)
└── memes-pack/                 # Banco de imagens/vídeos + catálogos (quando aplicável)
```

---

## 3. Como Criar um Novo Estilo e Padrão de Thumbnails a Partir de Qualquer Canal (Regra Permanente)

Sempre que o usuário mandar um link de canal ou perfil (**YouTube, Instagram, TikTok**) ou escolher um achado do caçador (`.claude/ferramentas/cacador/cacar_canais_dark.py`):
1. O Prisma escolhe um **nome técnico neutro de estilo** (sem nome de youtuber/criador), baixa **2 a 5 vídeos** representativos **E TODAS as thumbnails (capas)** com `yt-dlp` (`--write-thumbnail --convert-thumbnails jpg`) para `4-estilos/<estilo>/referencias/miniaturas/` com `folha-miniaturas.jpg`.
2. Roda o destrinchador completo frame a frame + áudio separado + transcrição + pausas:
   ```powershell
   python .claude/ferramentas/referencias/destrinchar_canal.py <url-ou-pasta> --estilo <nome-tecnico> --criador <nome-tecnico> --quantidade 4
   ```
3. Roda o **Módulo de Auto-Aprendizado** para consolidar os padrões em `padroes-aprendidos.json`, `RELATORIO-PADROES.md` e no cérebro global `4-estilos/_cerebro-padroes/banco-padroes.json`:
   ```powershell
   python .claude/ferramentas/aprendizado/ler_padroes.py --estilo <nome-tecnico>
   ```
4. **Análise e geração de Thumbnails no padrão do estilo:** estuda `miniaturas/folha-miniaturas.jpg` (composição, cores, iluminação, tipografia e contraste), documenta o padrão em `estilo.md` / `miniatura.md` e gera novas thumbnails via **Gemini / Nano Banana** sem copiar personagens ou textos de terceiros.
5. **SEO obrigatório em todo envio:** definir sempre `defaultLanguage` + `defaultAudioLanguage` completos (`pt-BR` ou `en-US`), `categoryId` correta por canal (`1` Film & Animation, `27` Education, `24` Entertainment), 10–15 tags reais do nicho e `containsSyntheticMedia: false`.
6. Cria `estilo.md` copiando **apenas a engenharia criativa** (ritmo, câmera, paleta, som, pausas, estrutura de roteiro e padrão de capa) — **sem nomes de youtubers, personagens ou textos de terceiros**.
