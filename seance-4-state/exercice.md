# Séance 4 : le state et les backends

**Notions** : fichier d'état, backend distant, import, taint / replace, drift.

## Énoncé
1. Applique la correction de la séance 1 (local_file). Ouvre `terraform.tfstate` : pourquoi ne jamais le modifier à la main ni le mettre dans Git ?
2. `terraform state list`, `terraform state show local_file.bonjour`.
3. **Drift** : modifie `bonjour.txt` à la main, lance `terraform plan`. Que constates-tu ? Corrige avec `apply`.
4. **Replace** : lance `terraform apply -replace=local_file.bonjour`. Quelle différence avec l'ancienne commande `taint` ?
5. **Backend** : ajoute un backend local avec `path = "states/dev.tfstate"`, puis `terraform init -migrate-state`.
6. **Import** : crée à la main un conteneur `docker run -d --name existant nginx:alpine`. Écris une ressource `docker_container` correspondante et un bloc `import` avec l'id du conteneur (`docker inspect -f '{{.Id}}' existant`). Lance `terraform plan`, puis `apply`.
7. **Backend distant** (lecture) : explique pourquoi on utilise S3, Azure Blob ou Terraform Cloud en équipe, et le rôle du verrouillage.
8. `destroy`.
