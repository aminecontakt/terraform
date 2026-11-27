# Cours Terraform : exercices et corrections

6 séances, chacune avec un énoncé (`exercice.md`) et une correction (`correction/`).
La séance 1 n'a besoin que de Terraform. Les suivantes utilisent le provider Docker en local : aucun compte cloud ni frais.

## Prérequis
- Terraform >= 1.5 (`terraform version`)
- Docker installé et démarré à partir de la séance 2 (`docker ps`)
- Un terminal, un éditeur (VS Code), notions de Linux
- Git (utile, pas obligatoire)

## Séances
| # | Thème | Dossier |
|---|-------|---------|
| 1 | Les bases | seance-1-bases |
| 2 | Providers, resources et data sources | seance-2-providers |
| 3 | Variables, outputs et expressions | seance-3-variables |
| 4 | Le state et les backends | seance-4-state |
| 5 | Modules et organisation du code | seance-5-modules |
| 6 | Bonnes pratiques et projet final | seance-6-projet |

## Cycle à répéter
`terraform init`, `terraform plan`, `terraform apply`, puis `terraform destroy`.
Autres commandes : `terraform fmt`, `terraform validate`.

## Méthode
Les étudiants travaillent dans un dossier `travail/`, puis comparent avec `correction/`.
Voir `TESTS.md` pour ce qui a été vérifié.
