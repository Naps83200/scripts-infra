# Questions de synthese Git

## 1. Quelle est la difference entre Git et GitHub ?

Git est un outil local qui versionne les fichiers : il garde l'historique des modifications sur ma machine. GitHub est un service en ligne qui heberge des depots Git, permet de les partager et d'y collaborer (issues, pull requests). Git fonctionne sans GitHub ; GitHub a besoin de Git.

## 2. Quel est le cycle de contribution de base ?

1. `git status` pour voir l'etat du depot
2. modifier ou creer des fichiers
3. `git add <fichier>` pour les placer en zone d'index
4. `git commit -m "message"` pour enregistrer une version
5. `git push` pour envoyer les commits vers GitHub

## 3. Pourquoi faire un pull avant un push ?

Pour recuperer les commits que d'autres personnes ont pu envoyer entre-temps. Sans cela, le push est refuse si le depot distant a evolue, ou provoque des conflits. Un `git pull` avant de pousser permet de fusionner d'abord, puis d'envoyer un historique coherent.

## 4. Quels sont de bons et de mauvais messages de commit ?

Bons messages :

- `feat: script de purge des logs de plus de N jours`
- `fix: correction d'un caractere parasite dans un commentaire`
- `docs: ajout du README avec usage et prerequis`

Mauvais messages :

- `update`
- `modif`
- `ca marche enfin`

Un bon message dit ce qui a change et pourquoi, avec un prefixe (`feat`, `fix`, `docs`, `chore`). Un mauvais message ne permet pas de comprendre l'historique sans ouvrir le code.
