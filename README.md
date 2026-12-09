# scripts-infra

Collection de scripts d'administration systeme, versionnes avec Git.

## Scripts disponibles

| Script | Langage | Role |
|--------|---------|------|
| `bash/purge-logs.sh` | Bash | Supprime les fichiers `.log` de plus de N jours dans un dossier |
| `bash/generer-faux-logs.sh` | Bash | Cree un jeu de faux logs de test dans `/tmp/faux-logs` |
| `powershell/info-systeme.ps1` | PowerShell | Affiche nom, OS, version et RAM de la machine |

## bash/purge-logs.sh

Supprime les fichiers `*.log` de plus de N jours dans un dossier donne.
Idempotent : relancable autant de fois que necessaire, sans effet de bord.

### Usage

```bash
./bash/purge-logs.sh <dossier> [jours]
./bash/purge-logs.sh /tmp/faux-logs 30
```

| Parametre | Obligatoire | Defaut | Description |
|---|---|---|---|
| `<dossier>` | oui | - | dossier a purger |
| `[jours]` | non | `30` | age minimum des fichiers supprimes |

### Codes retour

| Code | Signification |
|---|---|
| 0 | purge effectuee (ou rien a faire) |
| 1 | usage incorrect |
| 2 | dossier introuvable |
| 3 | droits insuffisants |

Le code 3 ne se teste pas en root, qui peut ecrire partout : utiliser un
utilisateur sans privileges.

### Journalisation et planification

Le script journalise chaque execution dans `/tmp/purge-logs.log`.
La planification en cron et la preuve d'execution sont decrites dans
`docs/cron.md`.

### Tests

Generer le jeu de test, puis lancer la purge :

```bash
./bash/generer-faux-logs.sh
./bash/purge-logs.sh /tmp/faux-logs 30
```

Le script passe `shellcheck` sans aucun avertissement.

## Avertissement

A tester exclusivement sur un dossier jetable comme `/tmp/faux-logs`, jamais
sur `/var/log`. Le dossier cible est toujours passe en argument : le script n'a
volontairement aucune valeur par defaut.
