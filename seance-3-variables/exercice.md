# Séance 3 : variables, outputs et expressions

**Notions** : types, validation, count / for_each, conditions.

## Énoncé (paramétrer la séance 2 avec 1 à 3 instances)
1. Reprends la séance 2.
2. Crée `variables.tf` : `instance_count` (number, défaut 1, validation : entre 1 et 3), `base_port` (number, défaut 8080), `env` (string, valeurs dev / test / prod).
3. Avec `count`, crée `instance_count` conteneurs `<env>-web-<index>` sur les ports `base_port + index`.
4. Ajoute une condition : si `env == "prod"`, ajoute la politique `restart = "always"`, sinon `"no"`.
5. Outputs : liste des noms et liste des URL (expression `for`).
6. Teste `-var="instance_count=3"` puis `-var="instance_count=4"` (doit échouer).
7. Variante : remplace `count` par `for_each` sur un `set(string)` de noms. Compare en retirant un élément du milieu.
8. `destroy`.
