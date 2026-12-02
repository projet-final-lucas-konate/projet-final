#!/bin/bash

# Arrête le script en cas d'erreur
set -e

# Récupère les dernières modifications
if ! git pull origin main; then
    echo "Échec de la récupération des fichiers"
    exit 1
fi

# Construit l'image Docker
if ! docker build -t projet-final .; then
    echo "Échec de la construction de l'image"
    exit 1
fi

# Supprime l'ancien conteneur
docker rm -f site 2>/dev/null || true

# Lance le nouveau conteneur
if ! docker run -d --restart unless-stopped --name site -p 8081:80 projet-final; then
    echo "Échec du lancement du conteneur"
    exit 1
fi

# Vérifie que le site répond
if curl -f http://localhost:8081 > /dev/null; then
    echo "Déploiement réussi"
else
    echo "Échec du déploiement"
    exit 1
fi
