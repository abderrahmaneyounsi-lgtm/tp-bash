# Réponses aux questions de réflexion

## Ex 2.1
`chmod 644` donne `rw-r--r--` : lecture/écriture pour le propriétaire, lecture seule pour le groupe et les autres. Le propriétaire ne peut pas l'exécuter car il n'a pas le bit `x`.

## Ex 2.2
Les guillemets autour de "$UTILISATION" évitent une erreur de syntaxe si la variable est vide ou contient des espaces : sans eux, le test devient `[ -ge 80 ]`.

## Ex 2.3
Sans `set -Eeuo pipefail`, si `tar` échoue, le script continue à tort : il affiche "Sauvegarde OK" et peut supprimer les anciennes sauvegardes alors qu'aucune nouvelle n'a été créée.

## Ex 2.4
Cron s'exécute avec un environnement minimal (PATH réduit, pas de shell de connexion, répertoire de travail différent de celui du terminal). Les chemins relatifs ne pointent donc pas vers le bon dossier, d'où l'usage de chemins absolus.

## Ex 2.5
Étapes à ajouter pour un vrai pipeline CI : déclenchement automatique (webhook ou push), linting (shellcheck), installation des dépendances, build, tests unitaires, archivage des artefacts, déploiement, notifications.
Points de défaillance à gérer avec des codes de retour distincts : clone/pull (réseau, authentification), build, tests, déploiement, disque plein, droits d'accès.
