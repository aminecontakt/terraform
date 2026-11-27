# Séance 1 : les bases

**Notions** : infrastructure as code, installation, premier fichier .tf, init / plan / apply / destroy.

## Énoncé (local_file)
1. Vérifie l'installation : `terraform version`.
2. Dans `travail/`, crée `main.tf` avec le provider `hashicorp/local`.
3. Avec une ressource `local_file`, crée `bonjour.txt` contenant `Bonjour Terraform`.
4. Exécute `terraform init`, `terraform fmt`, `terraform validate`, `terraform plan`, `terraform apply`.
5. Vérifie que `bonjour.txt` existe. Relance `plan` : que dit-il ?
6. Modifie le contenu dans le code, relance `plan` puis `apply`. Que se passe-t-il ?
7. Supprime le fichier à la main, relance `plan`. Que propose Terraform ?
8. `terraform destroy`.

## Questions
- Que contiennent `.terraform/` et `.terraform.lock.hcl` ?
- Quelle différence entre approche déclarative et script impératif ?
