# Réponses
- Le state lie le code aux ressources réelles. Il peut contenir des secrets : pas dans Git.
- Drift : `plan` détecte que le fichier ne correspond plus et propose de le recréer.
- `-replace` remplace `taint` : on force la recréation dans la commande, sans modifier le state avant.
- Un backend distant partage l'état et verrouille les `apply` simultanés.
- Import : le bloc `import` (Terraform >= 1.5) remplace `terraform import` en ligne de commande.
