#!/bin/bash
# ------------------------------------------------------------
# purge-logs.sh
# Objet    : liste les fichiers de log de plus de 30 jours
# Auteur   : olivier.yvin@oclock.school
# Usage    : ./purge-logs.sh [chemin] [jours]
# Pre√requis: lecture sur le dossier cible, teste√ sur Debian 13
# ------------------------------------------------------------

CHEMIN="${1:-/var/log}"
JOURS="${2:-30}"

echo "Fichiers de plus de $JOURS jours dans $CHEMIN :"
find "$CHEMIN" -type f -name "*.log" -mtime +"$JOURS"

# La suppression est volontairement commente tant que le script n'est pas valide√©
# find "$CHEMIN" -type f -name "*.log" -mtime +"$JOURS" -delete
