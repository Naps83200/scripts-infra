# scripts-infra

Collection de scripts d'administration systeme, versionnes avec Git.

## Scripts disponibles

| Script | Langage | Role |
|--------|---------|------|
| `bash/purge-logs.sh` | Bash | Liste les fichiers `.log` de plus de N jours |
| `powershell/info-systeme.ps1` | PowerShell | Affiche nom, OS, version et RAM de la machine |

## Utilisation

Script Bash, sur Linux :

```bash
./bash/purge-logs.sh /var/log 30
```

Script PowerShell, sur Windows :

```powershell
.\powershell\info-systeme.ps1
```

## Prerequis

- Bash : lecture sur le dossier cible, teste sur Debian 13
- PowerShell 5.1 ou superieur, teste sur Windows 11

## Avertissement

Testez toujours les scripts sur une machine de test avant de les utiliser en production. La suppression est volontairement desactivee dans `purge-logs.sh`.
