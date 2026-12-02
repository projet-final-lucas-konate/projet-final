#!/bin/bash

# Arrête le script en cas d'erreur
set -e

# Récupère les dernières modifications
git pull origin main

# Construit l'image Docker
docker build -t projet-final .

# Supprime l'ancien conteneur
docker rm -f site 2>/dev/null || true

# Lance le nouveau conteneur
docker run -d --name site -p 8081:80 projet-final

# Vérifie que le site répond
if curl -f http://localhost:8081 > /dev/null; then
    echo "Déploiement réussi"
else
    echo "Échec du déploiement"
    exit 1
fi
