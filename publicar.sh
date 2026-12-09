#!/usr/bin/env bash
# Ejecutar desde Git Bash, con el ZIP descomprimido.
set -euo pipefail
cd "$(dirname "$0")"
url='https://github.com/MariaCeli382/Huella.git'
pausa() { read -r -p 'Toma la captura de esta terminal. Pulsa Enter para continuar. ' respuesta; }
git_mostrar() { printf '$ git'; printf ' %q' "$@"; printf '\n'; git "$@"; }

if [[ ! -d Huella-trabajo ]]; then
  git_mostrar clone -b develop historial.bundle Huella-trabajo
fi
cd Huella-trabajo
if [[ ! -d .git ]]; then
  echo 'La carpeta Huella-trabajo debe contener la copia del proyecto.'; exit 1
fi
if ! git show-ref --verify --quiet refs/heads/feature/ui-kit; then
  git branch feature/ui-kit de70c34
fi
origen=$(git remote get-url origin)
case "$origen" in
  *historial.bundle) git remote set-url origin "$url" ;;
  "$url") ;;
  *) echo 'La copia corresponde a otro destino. Revisa la carpeta Huella-trabajo.'; exit 1 ;;
esac
git_mostrar switch feature/ui-kit
if ! git cat-file -e HEAD:REVISION.md 2>/dev/null; then
  read -r -p 'Nombre de la estudiante que realizo la prueba: ' nombre
  read -r -p 'Correo de commits de tu cuenta GitHub (puedes usar el noreply de Settings > Emails): ' correo
  read -r -p 'Describe con tus palabras que probaste en la pagina y que resultado observaste: ' nota
  [[ -n "$nombre" && "$correo" == *@* && -n "$nota" ]] || { echo 'Faltan datos de la revision. Ejecuta de nuevo.'; exit 1; }
  git config --local user.name "$nombre"
  git config --local user.email "$correo"
  printf '# Revisión de la interfaz\n\n%s\n' "$nota" > REVISION.md
  git_mostrar add -- REVISION.md
  git_mostrar status --short --branch
  git_mostrar commit -m "Documenta la prueba individual del sistema de rescates" -- REVISION.md
fi
git_mostrar log -1 --oneline --decorate
pausa
git_mostrar switch develop
git_mostrar merge --no-ff feature/ui-kit -m "Integra la revisión individual del UI Kit"
git_mostrar log --graph --decorate --oneline -7
pausa
echo 'Destino de publicación:'
git_mostrar remote get-url origin
git_mostrar push --atomic -u origin develop feature/ui-kit
git_mostrar ls-remote --heads origin develop feature/ui-kit
echo 'Abre https://github.com/MariaCeli382/Huella y comprueba los archivos y las ramas.'
pausa
