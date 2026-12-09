# Planification de purge-logs.sh

## Ligne de crontab

```cron
30 2 * * * /root/scripts-infra/bash/purge-logs.sh /tmp/faux-logs 30 >> /tmp/purge-cron.log 2>&1
```

## Lecture des cinq champs

| Champ | Valeur | Signification |
|---|---|---|
| minute | `30` | a la 30e minute |
| heure | `2` | de la 2e heure |
| jour du mois | `*` | tous les jours du mois |
| mois | `*` | tous les mois |
| jour de la semaine | `*` | tous les jours de la semaine |

Soit : tous les jours a 2h30 du matin.

La sortie standard et les erreurs sont redirigees vers `/tmp/purge-cron.log`,
sinon cron les enverrait dans un e-mail local que personne ne lit.

## Preuve d'execution

Teste d'abord en `* * * * *`. Extrait de `/tmp/purge-logs.log` :

```text
[2026-12-09 17:15:01] === Demarrage : dossier=/tmp/faux-logs, seuil=30 jours ===
[2026-12-09 17:15:01] 4 fichier(s) de plus de 30 jours supprime(s)
[2026-12-09 17:15:01] === Fin de la purge ===
[2026-12-09 17:16:01] === Demarrage : dossier=/tmp/faux-logs, seuil=30 jours ===
[2026-12-09 17:16:01] Aucun fichier a supprimer
[2026-12-09 17:16:01] === Fin de la purge ===
[2026-12-09 17:17:01] === Demarrage : dossier=/tmp/faux-logs, seuil=30 jours ===
[2026-12-09 17:17:01] Aucun fichier a supprimer
[2026-12-09 17:17:01] === Fin de la purge ===

```

Ces trois executions ont ete declenchees par cron, sans aucune intervention.
La premiere supprime 4 fichiers ; les deux suivantes ne trouvent plus rien a
faire et ne produisent aucune erreur : le script est idempotent.
