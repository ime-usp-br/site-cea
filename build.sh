#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

page() {
  local out=$1
  local body=$2
  { cat cabecalho.html; cat "$body"; cat rodape.html; } > "$out"
}

years_of() {
  local dir=$1
  local f
  for f in "$dir"/*.html; do
    basename "$f" .html
  done | sort -r
}

build_year() {
  local dir=$1
  local prefix=$2
  local year=$3
  local title=$4
  local phrase=$5
  local out=$6
  local y

  {
    cat cabecalho.html
    printf '<div class="container">\n\n'
    printf '<h3>%s</h3>\n\n' "$title"
    printf '<div style="padding-top: 10px; padding-bottom: 20px; margin-bottom: 20px;">\n'
    printf '<form method="get" onsubmit="return false;">\n'
    printf '%s\n' "$phrase"
    printf '<select id="menu_ano" onchange="if(this.value){location.href=\x27%s-\x27+this.value+\x27.html\x27;}">\n' "$prefix"
    printf '<option value=""></option>\n'
    for y in $(years_of "$dir"); do
      printf '<option value="%s">%s</option>\n' "$y" "$y"
    done
    printf '</select>\n</form>\n</div>\n\n'
    cat "$dir/$year.html"
    printf '\n</div>\n'
    cat rodape.html
  } > "$out"
}

for p in index consultas projetos publicacoes administracao contato; do
  page "$p.html" "src/$p.html"
done

for y in $(years_of consultas); do
  build_year consultas consultas "$y" "Publicações de Consultas" "Consulte as consultas por ano:" "consultas-$y.html"
done

for y in $(years_of projetos); do
  build_year projetos projetos "$y" "Publicações de Projetos" "Consulte os projetos por ano:" "projetos-$y.html"
done

latest_consultas=$(years_of consultas | head -n 1)
latest_projetos=$(years_of projetos | head -n 1)
cp "consultas-$latest_consultas.html" bibliotecaconsulta.html
cp "projetos-$latest_projetos.html" bibliotecaprojeto.html

echo "Build concluído."
