# Séance 2 : providers, resources et data sources

**Notions** : provider Docker, ressources, data sources, dépendances.

## Énoncé (déployer un serveur simple)
1. Déclare le provider `kreuzwerker/docker` (~> 3.0).
2. Crée `docker_image` pour `nginx:alpine`.
3. Crée `docker_container` nommé `tp2-nginx`, port interne 80 vers 8080 sur ta machine, en utilisant l'image ci-dessus (dépendance implicite).
4. Ajoute un `docker_network` `tp2-net` et attache le conteneur avec `networks_advanced`.
5. Ajoute un `data "docker_network"` qui lit le réseau `bridge` et affiche son id avec un `output`.
6. `init`, `plan`, `apply`. Ouvre http://localhost:8080.
7. Utilise `terraform graph` ou `plan` pour repérer l'ordre de création. Quand faut-il un `depends_on` ?
8. `destroy`.
