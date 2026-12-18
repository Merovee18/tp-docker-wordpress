TP Docker – Déploiement WordPress et MySQL avec Docker Compose

 1. Présentation du projet

Ce projet a été réalisé dans le cadre du cours Docker à EPSI.

L'objectif est de déployer une application WordPress connectée à une base de données MySQL en utilisant Docker et Docker Compose, exclusivement en ligne de commande.

L'environnement utilisé est Ubuntu sous WSL sur Windows, sans utilisation de Docker Desktop.

Le TP est organisé en trois niveaux :

- Niveau 1 : Novice
- Niveau 2 : Engineer
- Niveau 3 : Architect

 2. Architecture technique

La stack est composée de trois services indépendants :

| Service | Image | Fonction | Port |

| WordPress | Image personnalisée basée sur wordpress:php8.3-apache | Application web | 3000 |
| MySQL | mysql:8.4 | Stockage des données | Aucun port publié |
| phpMyAdmin | phpmyadmin:5-apache | Administration de MySQL | 8081 |

 Architecture réseau

Les trois services communiquent au moyen d'un réseau Docker privé de type bridge nommé tp_network.

WordPress et phpMyAdmin accèdent à MySQL via le nom du service db sur le port interne 3306.

Le port MySQL n'est pas publié sur l'hôte.

 Volumes persistants

Deux volumes Docker nommés sont utilisés :

- mysql_data : conserve les données de la base MySQL.
- wordpress_data : conserve les fichiers WordPress.

Ces volumes permettent de conserver les données après la suppression et la recréation des conteneurs.

 3. Technologies utilisées

- Docker Engine
- Docker Compose
- Ubuntu sous WSL
- WordPress
- MySQL 8.4
- phpMyAdmin
- Apache
- Git et GitHub
 4. Structure du projet


tp-docker-wordpress/
│
├── Dockerfile
├── compose.yml
├── .env
├── .gitignore
├── README.md
│
└── captures/
   └── Niveau1/
    ├── 01-docker-hello-world.png
    ├── 02-demarrage-niveau1-reseau-volumes.png
    ├── 03-wordpress-dashboard.png
    ├── 04-article-publie.png 1 & 2
    ├── 05-persistance.mp4
    ├── Niveau1.png 
   └── Niveau2/
    ├── 06-dockerfile-build-image.png
    ├── 07-healthcheck.png
    ├── 08-network-inspect.png
    ├── 09-memoire.png
    ├── Niveau2.png
   └── Niveau3/
    ├── 10-stack-complete.png
    ├── 11-phpmyadmin.png
    ├── 12-wordpress_db.png
    ├── Niveau3.png

Le fichier .env contient les variables d'environnement et les identifiants de connexion. Il est exclu du dépôt Git grâce au fichier .gitignore.

 5. Niveau 1 – Novice

 Objectifs

- Créer un réseau Docker dédié.
- Déployer MySQL avec un volume persistant.
- Déployer WordPress avec son propre volume.
- Publier WordPress sur le port 3000.
- Connecter WordPress à MySQL via le réseau Docker.
- Installer WordPress et publier un article.
- Vérifier la persistance des données.

 Vérifications réalisées

La commande suivante permet de démarrer les services :

```bash
docker compose up -d
```

Pour consulter les conteneurs :

```bash
docker compose ps
```

Pour afficher les réseaux :

```bash
docker network ls
```

Pour afficher les volumes :

```bash
docker volume ls
```

Un article WordPress a été créé et publié. Après l'arrêt et le redémarrage des conteneurs avec docker compose down puis docker compose up -d, l'article est toujours présent.

Cela valide le fonctionnement des volumes persistants.

 6. Niveau 2 – Engineer

 Objectifs

- Construire une image WordPress personnalisée avec un Dockerfile.
- Ajouter des Health Checks.
- Configurer une politique de redémarrage automatique.
- Limiter la mémoire de WordPress à 512 Mo.
- Inspecter le réseau Docker.
- Utiliser un fichier .env pour les identifiants.

 Dockerfile

L'image personnalisée est construite à partir de wordpress:php8.3-apache.

L'utilitaire curl est installé afin de permettre le contrôle de santé du service WordPress.

 Health Checks

MySQL est contrôlé à l'aide de mysqladmin ping.

WordPress est contrôlé à l'aide d'une requête HTTP sur wp-login.php.

 Restart policy

Les services utilisent la politique :

```yaml
restart: unless-stopped
```

 Limitation mémoire

Le conteneur WordPress est limité à 512 Mo grâce à :

```yaml
mem_limit: 512m
```

 Inspection réseau

Le réseau est vérifié avec :

```bash
docker network inspect NOM_DU_RESEAU
```

Cette commande permet de vérifier que les conteneurs sont connectés au réseau dédié.

 7. Niveau 3 – Architect

 Objectifs

- Décrire l'ensemble de la stack dans compose.yml.
- Ajouter phpMyAdmin.
- Publier phpMyAdmin sur le port 8081.
- Utiliser docker compose up et docker compose down.
- Ne pas publier le port MySQL sur l'hôte.

 Accès aux applications

- WordPress : http://localhost:3000
- Administration WordPress : http://localhost:3000/wp-admin
- phpMyAdmin : http://localhost:8081

 Sécurisation de l'accès MySQL

Le port 3306 n'est pas publié sur l'hôte.

MySQL reste accessible aux autres services connectés au réseau Docker privé.

phpMyAdmin permet d'administrer la base wordpress_db.

 8. Commandes principales

 Démarrer les services

```bash
docker compose up -d
```

 Construire et démarrer

```bash
docker compose up -d --build
```

 Arrêter et supprimer les conteneurs

```bash
docker compose down
```

 Vérifier les conteneurs

```bash
docker compose ps
```

 Consulter les logs

```bash
docker compose logs
```

 Vérifier les volumes

```bash
docker volume ls
```

 Vérifier les réseaux

```bash
docker network ls
```

 Inspecter le réseau

```bash
docker network inspect NOM_DU_RESEAU
```

 9. Conclusion

Ce TP a permis de mettre en pratique les principaux concepts de Docker et Docker Compose.

Le déploiement repose sur plusieurs conteneurs indépendants communiquant au travers d'un réseau Docker dédié.

Les volumes assurent la persistance des données, les Health Checks permettent de contrôler l'état des services et les politiques de redémarrage améliorent leur disponibilité.

L'ajout de phpMyAdmin facilite l'administration de MySQL sans exposer directement le port de la base de données sur l'hôte.

L'ensemble de la stack est déployable et administrable en ligne de commande, sans Docker Desktop.
