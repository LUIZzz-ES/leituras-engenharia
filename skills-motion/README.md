# Skills de motion design e vídeo

Coleção de skills para o Claude Code: animação, vídeo, 3D e motion graphics.
Os arquivos das skills **não** ficam neste repositório (alguns pesam centenas de MB). O `install.sh` baixa
cada repo original e copia as skills para `~/.claude/skills`.

```bash
bash skills-motion/install.sh            # instala as 53 skills em ~/.claude/skills
bash skills-motion/install.sh --libs     # + ffmpeg, manim, librosa, whisperx, remotion CLI
bash skills-motion/install.sh ./.claude/skills   # instala só neste projeto
```

Rodar de novo atualiza tudo.

## Skills (instaladas pelo script)

| Repo | Skills | Para quê |
|---|---|---|
| [NiazMorshed2007/reanimate](https://github.com/NiazMorshed2007/reanimate) | `reanimate` | Clonar uma animação de um site, vídeo, gif ou Lottie, quadro a quadro |
| [remotion-dev/skills](https://github.com/remotion-dev/skills) | 14 × `remotion-*` | Vídeo em React com Remotion (criar, legendas, mapas, render, studio…) |
| [LottieFiles/motion-design-skill](https://github.com/LottieFiles/motion-design-skill) | `motion-design` | Princípios de timing, easing e coreografia para UI |
| [Tejashmakwana/motionmaxxing](https://github.com/Tejashmakwana/motionmaxxing) | `motionmaxxing` | Filmes de motion graphics para lançamentos e promos (GSAP) |
| [Leonxlnx/cinetic](https://github.com/Leonxlnx/cinetic) | `cinetic`, `cinetic-studio` | Kit Remotion para anúncios, tipografia cinética e VFX |
| [alchaincyf/huashu-art-motion](https://github.com/alchaincyf/huashu-art-motion) | `huashu-art-motion` | Animação artística e explicativa, 36 estilos (em chinês) |
| [EL4CTEO/blender-skills](https://github.com/EL4CTEO/blender-skills) | 25 × `blender-*` | Blender: modelagem, rigging, materiais, render, simulação, export |
| [alexgreensh/anidoodle](https://github.com/alexgreensh/anidoodle) | `anidoodle` | Ilustrações e animações desenhadas em código, 32 estilos |
| [storytold/effectcraft](https://github.com/storytold/effectcraft) | `effectcraft` | Composições estilo After Effects via MCP/CLI |
| [Vincentwei1021/mg-styles-15](https://github.com/Vincentwei1021/mg-styles-15) | `mg-styles-15` | Referência: 15 estilos de MG com prompts e código (sem os vídeos) |

## Bibliotecas e ferramentas (não são skills)

Usadas pelas skills acima. `--libs` instala as principais; o resto entra por projeto.

| Ferramenta | Instalação |
|---|---|
| [FFmpeg](https://github.com/FFmpeg/FFmpeg) | `apt install ffmpeg` / `brew install ffmpeg` |
| [Manim](https://github.com/ManimCommunity/manim) | `pip install manim` |
| [librosa](https://github.com/librosa/librosa) (análise de áudio) | `pip install librosa` |
| [WhisperX](https://github.com/m-bain/whisperX) (transcrição com tempo por palavra) | `pip install whisperx` |
| [react-postprocessing](https://github.com/pmndrs/react-postprocessing) | `npm i @react-three/postprocessing` |
| [three.quarks](https://github.com/Alchemist0823/three.quarks) (partículas) | `npm i three.quarks` |
| [Tweakpane](https://github.com/cocopon/tweakpane) (painel de ajustes) | `npm i tweakpane` |
| [Openverse API](https://api.openverse.org/v1/) | API pública de imagens e áudios com licença aberta; sem instalação |

## Licenças

Cada skill mantém a licença do repo de origem (MIT ou Apache-2.0 na maioria). O repo `remotion-dev/skills`
não traz arquivo de licença, e o próprio Remotion exige licença paga para empresas acima de certo
tamanho: veja `remotion-license`.
