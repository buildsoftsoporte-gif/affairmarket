#!/bin/bash
# Cambia el dominio en todos los archivos con URLs absolutas.
# Uso:  ./set-dominio.sh affairmarket.co
set -euo pipefail

NUEVO="${1:-}"
if [ -z "$NUEVO" ]; then
  echo "Uso: ./set-dominio.sh tudominio.com   (sin https:// ni barra final)"
  exit 1
fi

ACTUAL=$(grep -o 'https://[a-zA-Z0-9.-]*' index.html | head -1 | sed 's|https://||')
echo "Dominio actual : $ACTUAL"
echo "Dominio nuevo  : $NUEVO"

for f in index.html robots.txt sitemap.xml llms.txt llms-full.txt; do
  [ -f "$f" ] || continue
  sed -i '' "s|https://$ACTUAL|https://$NUEVO|g" "$f"
  echo "  actualizado: $f"
done

# refrescar lastmod del sitemap
sed -i '' "s|<lastmod>.*</lastmod>|<lastmod>$(date +%F)</lastmod>|" sitemap.xml

echo
echo "Listo. Referencias restantes al dominio viejo: $(grep -rc "$ACTUAL" index.html robots.txt sitemap.xml llms.txt llms-full.txt 2>/dev/null | awk -F: '{s+=$2} END{print s+0}')"
