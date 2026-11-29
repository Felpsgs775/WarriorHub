#!/usr/bin/env bash
set -e

# Segurança: só roda na raiz do repositório
[ -d .git ] || { echo "Rode na raiz do repositório (onde fica a pasta .git)."; exit 1; }

# ---------- 1) REMOVE / CORRIGE o que está com nome errado ----------
if [ -d frontend/lifehub-ui ] && [ ! -d frontend/warriorhub-ui ]; then
  mv frontend/lifehub-ui frontend/warriorhub-ui
fi

for d in backend/src/LifeHub.* tests/LifeHub.*; do
  [ -d "$d" ] || continue
  novo="${d/LifeHub/WarriorHub}"
  if [ ! -e "$novo" ]; then
    mv "$d" "$novo"
  elif find "$d" -type f ! -name .gitkeep | grep -q .; then
    echo "Atenção: $d tem arquivos e não foi removida. Confira manualmente."
  else
    rm -rf "$d"
  fi
done

# Sobras do template do Vite que não usamos
rm -f  frontend/warriorhub-ui/src/App.css
rm -rf frontend/warriorhub-ui/src/assets

# ---------- 2) CRIA as pastas ----------
# Backend e testes (só as pastas por enquanto)
mkdir -p backend/src/WarriorHub.{Domain,Application,Infrastructure,WebAPI}
mkdir -p tests/WarriorHub.{Domain,Application,Integration}.Tests

# Documentação
mkdir -p docs
touch docs/architecture.md docs/database.md

# Front-end (organização por features)
FRONT=frontend/warriorhub-ui/src
mkdir -p $FRONT/app \
         $FRONT/shared/{ui,lib,types} \
         $FRONT/data/{repositories,local}
mkdir -p $FRONT/features/{avatar,routine,goals,journal}/{components,hooks}
touch $FRONT/features/{avatar,routine,goals,journal}/{store.ts,types.ts}

# ---------- 3) Extras ----------
# Pastas vazias não vão para o GitHub; o .gitkeep resolve
find backend tests $FRONT -type d -empty -exec touch {}/.gitkeep \;

# Ignora arquivos gerados pelo .NET
for p in "bin/" "obj/" ".vs/"; do
  grep -qxF "$p" .gitignore 2>/dev/null || echo "$p" >> .gitignore
done

echo "Estrutura pronta:"
find backend tests docs $FRONT -type d | sort
