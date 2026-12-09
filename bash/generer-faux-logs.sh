#!/bin/bash
# ------------------------------------------------------------
# generer-faux-logs.sh
# Objet    : cree un jeu de faux logs d'ages differents dans /tmp/faux-logs
# Auteur   : olivier.yvin@oclock.school
# Usage    : ./generer-faux-logs.sh
# Prerequis: aucun, ecrit uniquement dans /tmp/faux-logs
# ------------------------------------------------------------
DOSSIER="/tmp/faux-logs"

mkdir -p "$DOSSIER" || exit 1
cd "$DOSSIER" || exit 1

touch -d "60 days ago" tres-vieux.log
touch -d "40 days ago" vieux1.log
touch -d "40 days ago" vieux2.log
touch -d "40 days ago" "rapport de mars.log"
touch -d "10 days ago" moyen.log
touch -d "2 days ago" recent.log
touch -d "40 days ago" archive-fevrier.gz

ls -l --time-style=long-iso
