# PROSPORT — Actualités sportives
PROSPORT est un portail dédié aux actualités sportives et aux différentes disciplines.

## 1. Présentation du projet

PROSPORT est un site web consacré à l'actualité sportive. Il permet de découvrir plusieurs disciplines comme le football, le basketball, le tennis et la Formule 1.

Ce projet a été réalisé dans le cadre du projet final Linux, Docker et GitHub. L'objectif principal est de mettre en place une infrastructure permettant de versionner, construire et déployer automatiquement un site web à l'aide de Docker et Git.

## 2. Technologies utilisées

- **HTML / CSS** : création et mise en forme du site.
- **Git** : gestion des versions du projet.
- **GitHub** : hébergement du dépôt et gestion des Pull Requests.
- **Linux Ubuntu** : environnement de travail et serveur.
- **Docker** : création et exécution du conteneur web.
- **Apache** : serveur web utilisé dans le conteneur.

## 3. Prérequis

Avant de commencer, il faut disposer de :

- Ubuntu ou Ubuntu sous WSL.
- Git.
- Docker.
- Un accès à Internet.

### Installation des outils sur Ubuntu

Mettre à jour les paquets :

```bash
sudo apt update
sudo apt install git docker.io -y
sudo systemctl enable --now docker
git --version
docker --version
sudo systemctl status docker
```

## 4. Installation du projet

### Récupérer le dépôt

Cloner le projet depuis GitHub :

```bash
git clone https://github.com/projet-final-lucas-konate/projet-final.git
```

Entrer dans le dossier :

```bash
cd projet-final
```

### Configurer le domaine local

Ajouter cette ligne dans le fichier `/etc/hosts` :

```text
127.0.0.1 prosport.test
```

Cette configuration permet d'utiliser `prosport.test` pour accéder au site depuis la machine locale.

## 5. Déploiement du site

Le projet utilise Docker pour construire et lancer le serveur web.

Pour effectuer le premier déploiement :

```bash
docker build -t projet-final .
```

Lancer le conteneur :

```bash
docker run -d --name site -p 8081:80 projet-final
```

Le site est ensuite accessible à l'adresse :

```text
http://prosport.test:8081
```

### Script de déploiement

Le script `scripts/deploy.sh` automatise le déploiement.

Pour l'utiliser :

```bash
chmod +x scripts/deploy.sh
./scripts/deploy.sh
```

Il permet de récupérer les dernières modifications de la branche principale, reconstruire l'image Docker, remplacer l'ancien conteneur et vérifier que le site répond.

Si tout fonctionne, le message suivant apparaît :

```text
Déploiement réussi
```

## 6. Statistiques du serveur

Le script `scripts/stats.sh` permet d'analyser les logs du serveur Apache.

Pour l'exécuter :

```bash
chmod +x scripts/stats.sh
./scripts/stats.sh
```

Il affiche :

- Le nombre total de requêtes HTTP.
- Le nombre d'erreurs 404.
- L'adresse IP la plus active.
- La page la plus demandée.

Il est également possible de choisir un autre conteneur :

```bash
./scripts/stats.sh nom-du-conteneur
```

## 7. Structure du projet

```text
projet-final/
├── Dockerfile
├── .dockerignore
├── README.md
├── scripts/
│   ├── deploy.sh
│   └── stats.sh
└── site/
    ├── index.html
    └── style.css
```

## 8. Organisation du travail

Le projet a été réalisé en groupe de deux.

- **Lucas** : création du site web PROSPORT et configuration de Docker.
- **Konate** : développement des scripts de déploiement et de statistiques, rédaction de la documentation et participation à la gestion des Pull Requests.

Le travail a été organisé avec GitHub Issues, des branches dédiées et des Pull Requests. Chaque modification a été soumise à une revue de code avant son intégration dans la branche principale.

## Captures d'écran

### Déploiement réussi
![Déploiement](captures/deploiement.png)

### Statistiques du serveur
![Statistiques](captures/statistiques.png)

### Accès au site - partie 1
![Accès au site 1](captures/acces-site1.png)

### Accès au site - partie 2
![Accès au site 2](captures/acces-site2.png)
