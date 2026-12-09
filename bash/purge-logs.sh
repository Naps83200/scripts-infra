#!/bin/bash
# ------------------------------------------------------------
# purge-logs.sh
# Objet    : supprime les fichiers de log de plus de N jours dans un dossier
# Auteur   : olivier.yvin@oclock.school
# Usage    : ./purge-logs.sh <dossier> [jours]
# Prerequis: droit d'ecriture sur le dossier cible, teste sur Debian 13
# Retour   : 0 = OK / 1 = usage incorrect / 2 = dossier introuvable
#            3 = droits insuffisants
# ------------------------------------------------------------

FICHIER_LOG="/tmp/purge-logs.log"

log() {
    echo "[$(date '+%Y-%m-%d %H:%M:%S')] $1" >> "$FICHIER_LOG"
}

if [ "$#" -lt 1 ]; then
    echo "Usage : $0 <dossier> [jours]" >&2
    echo "Exemple : $0 /tmp/faux-logs 30" >&2
    exit 1
fi

DOSSIER="$1"
JOURS="${2:-30}"

# Le nombre de jours doit etre un entier positif.
if ! [ "$JOURS" -ge 0 ] 2>/dev/null; then
    echo "Erreur : '$JOURS' n'est pas un nombre de jours valide" >&2
    echo "Usage : $0 <dossier> [jours]" >&2
    exit 1
fi

log "=== Demarrage : dossier=$DOSSIER, seuil=$JOURS jours ==="
echo "Purge de $DOSSIER, fichiers de plus de $JOURS jours"

if [ ! -d "$DOSSIER" ]; then
    echo "Erreur : le dossier $DOSSIER est introuvable" >&2
    log "ERREUR : dossier $DOSSIER introuvable"
    exit 2
fi

if [ ! -w "$DOSSIER" ]; then
    echo "Erreur : pas de droit d'ecriture sur $DOSSIER" >&2
    log "ERREUR : droits insuffisants sur $DOSSIER"
    exit 3
fi

NB=$(find "$DOSSIER" -type f -name "*.log" -mtime +"$JOURS" | wc -l)

if [ "$NB" -eq 0 ]; then
    echo "Aucun fichier de plus de $JOURS jours dans $DOSSIER, rien a faire"
    log "Aucun fichier a supprimer"
else
    echo "$NB fichier(s) a supprimer :"
    find "$DOSSIER" -type f -name "*.log" -mtime +"$JOURS" -print
    find "$DOSSIER" -type f -name "*.log" -mtime +"$JOURS" -delete
    log "$NB fichier(s) de plus de $JOURS jours supprime(s)"
fi

log "=== Fin de la purge ==="
exit 0
