#!/usr/bin/env bash
# Instala as skills de motion design / vídeo em ~/.claude/skills (ou no destino passado em $1).
# Uso: bash install.sh [destino] [--libs]
#   --libs  também instala as bibliotecas/ferramentas (ffmpeg, manim, librosa, whisperx, pacotes npm)
set -euo pipefail

DEST="${HOME}/.claude/skills"
LIBS=0
for a in "$@"; do
  case "$a" in
    --libs) LIBS=1 ;;
    *) DEST="$a" ;;
  esac
done
CACHE="${HOME}/.cache/skills-motion"
mkdir -p "$DEST" "$CACHE"

# repo|caminho(s) das skills dentro do repo ("." = raiz é a skill; "*" = todas em skills/)
REPOS=(
  "NiazMorshed2007/reanimate|skills/reanimate"
  "remotion-dev/skills|skills/*"
  "LottieFiles/motion-design-skill|skills/motion-design"
  "Tejashmakwana/motionmaxxing|.:motionmaxxing"
  "Leonxlnx/cinetic|skills/cinetic skills/cinetic-studio"
  "alchaincyf/huashu-art-motion|.:huashu-art-motion"
  "EL4CTEO/blender-skills|skills/*"
  "alexgreensh/anidoodle|skills/anidoodle"
  "storytold/effectcraft|.opencode/skills/effectcraft"
)

fetch() {  # clona ou atualiza
  local repo="$1" dir="$CACHE/${1//\//_}"
  if [ -d "$dir/.git" ]; then git -C "$dir" pull -q --ff-only || true
  else git clone -q --depth 1 "https://github.com/$repo" "$dir"; fi
  echo "$dir"
}

for entry in "${REPOS[@]}"; do
  repo="${entry%%|*}"; paths="${entry#*|}"
  dir="$(fetch "$repo")"
  for p in $paths; do
    if [[ "$p" == .:* ]]; then          # repo inteiro é a skill
      name="${p#.:}"
      rm -rf "$DEST/$name"
      cp -r "$dir" "$DEST/$name" && rm -rf "$DEST/$name/.git" "$DEST/$name/docs"
      echo "  + $name  ($repo)"
    else
      for s in $dir/$p; do
        [ -f "$s/SKILL.md" ] || continue
        name="$(basename "$s")"
        rm -rf "$DEST/$name"; cp -r "$s" "$DEST/$name"
        echo "  + $name  ($repo)"
      done
    fi
  done
done

# mg-styles-15 não é skill: é uma biblioteca de 15 estilos com prompts e código-fonte.
# Fica como material de referência (sem vídeos, que pesam ~500 MB).
dir="$CACHE/Vincentwei1021_mg-styles-15"
if [ ! -d "$dir/.git" ]; then
  git clone -q --depth 1 --filter=blob:limit=2m "https://github.com/Vincentwei1021/mg-styles-15" "$dir"
fi
rm -rf "$DEST/mg-styles-15"; cp -r "$dir" "$DEST/mg-styles-15"
( cd "$DEST/mg-styles-15" && rm -rf .git videos assets docs site )
cat > "$DEST/mg-styles-15/SKILL.md" <<'MD'
---
name: mg-styles-15
description: Biblioteca de 15 estilos de motion design (prompts, notas de estilo, código-fonte e rubric de revisão) para filmes curtos feitos com código (SVG/Canvas/WebGL/Three.js + ffmpeg). Use ao escolher ou reproduzir um estilo de MG.
---
Leia `README.md` para a lista de estilos, `prompts/` para o prompt de cada um, `template.md` como modelo
de prompt e `rubric.md` para revisar o resultado. O pipeline de render está em `harness/` e `lib/`.
MD
echo "  + mg-styles-15  (Vincentwei1021/mg-styles-15, referência)"

if [ "$LIBS" = 1 ]; then
  echo "Instalando bibliotecas..."
  command -v ffmpeg >/dev/null || { sudo apt-get update -y && sudo apt-get install -y ffmpeg; } || true
  pip install --upgrade manim librosa whisperx || true
  npm install -g remotion @remotion/cli || true
  echo "Pacotes npm por projeto: npm i @react-three/postprocessing three.quarks tweakpane"
fi

echo "Pronto: $(ls "$DEST" | wc -l) skills em $DEST"
