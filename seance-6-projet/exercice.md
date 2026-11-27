# Séance 6 : bonnes pratiques et projet final

**Notions** : Git, fmt / validate, secrets, CI/CD.

## Bonnes pratiques à appliquer
- Git : `.gitignore` (state, `.terraform/`, `*.tfvars` sensibles), commits petits, pull requests.
- `terraform fmt -check` et `terraform validate` avant chaque commit.
- Secrets : variables `sensitive = true`, jamais en dur dans le code, jamais dans Git.
- Versions figées (Terraform et providers).

## Projet final : application avec réseau, serveur et stockage, en modules
1. Un module `network` : un `docker_network`.
2. Un module `storage` : un `docker_volume`.
3. Un module `server` : un conteneur nginx attaché au réseau, avec le volume monté sur `/usr/share/nginx/html`.
4. Racine : assemble les trois modules, variable `env` avec validation, variable `secret_token` marquée `sensitive` passée en variable d'environnement du conteneur.
5. Outputs clairs (URL, nom du réseau, nom du volume), sans afficher le secret.
6. README du projet.
7. Workflow GitHub Actions : `fmt -check`, `init -backend=false`, `validate` à chaque pull request.
8. Dépose le projet dans Git et ouvre une pull request pour vérifier que le workflow passe.

## Critères
- `init`, `apply`, `destroy` sans erreur.
- Code formaté et validé, aucun secret ni state dans Git.
- Modules avec inputs et outputs documentés.
