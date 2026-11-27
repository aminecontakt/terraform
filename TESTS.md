# Ce qui a été testé (Terraform 1.9.8, Linux)

Testé :
- Séances 1 à 6 (corrections) : `terraform fmt -check`, `terraform init`, `terraform validate` : OK.
- Séance 1 : `apply`, dérive détectée par `plan`, `apply -replace`, `destroy` : OK (provider local, exécuté pour de vrai).
- Séance 4 : même cycle avec le backend local `states/dev.tfstate` : OK.
- Séance 3 : `plan -var=instance_count=4` est refusé avec le message de validation : OK.
- Séance 6 : sans `secret_token`, Terraform le demande : OK.

Non testé (pas de Docker dans l'environnement de préparation) :
- `apply` des séances 2, 3, 5 et 6 (conteneurs Docker réels), workspaces de la séance 5.
- Le bloc `import` de la séance 4 : fourni en exemple (`import-docker.tf.exemple`) avec des valeurs à remplacer.
- Le workflow GitHub Actions de la séance 6.
Teste ces séances une fois avec Docker avant le cours.
