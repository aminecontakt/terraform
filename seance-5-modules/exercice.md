# Séance 5 : modules et organisation du code

**Notions** : module avec inputs / outputs, registry, workspaces dev / prod.

## Énoncé
1. Crée `modules/webserver/` avec `main.tf`, `variables.tf`, `outputs.tf`.
2. Inputs : `name`, `port`, `image` (défaut `nginx:alpine`). Output : `url`.
3. À la racine, appelle le module avec `terraform.workspace` dans le nom (`${terraform.workspace}-web`) et un port différent selon le workspace (map `dev = 8081`, `prod = 8082`).
4. `terraform workspace new dev`, `apply`, puis `terraform workspace new prod`, `apply`. Vérifie les deux conteneurs avec `docker ps` et les deux states avec `terraform workspace list`.
5. Détruis chaque workspace.
6. Registry : cherche un module sur https://registry.terraform.io, lis ses inputs, outputs et sa version. Pourquoi figer la version ?
7. Organisation : sépare `main.tf`, `variables.tf`, `outputs.tf`, `versions.tf`.
