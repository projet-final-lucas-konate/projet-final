#!/bin/bash

# Définit le nom du conteneur
CONTAINER=${1:-site}

# Affiche le conteneur analysé
echo "Statistiques du conteneur : $CONTAINER"

# Vérifie que le conteneur existe
if ! docker inspect "$CONTAINER" > /dev/null 2>&1; then
    echo "Erreur : le conteneur $CONTAINER n'existe pas."
    exit 1
fi

# Récupère les logs du conteneur
LOGS=$(docker logs "$CONTAINER" 2>&1)

# Récupère uniquement les requêtes HTTP
REQUESTS=$(echo "$LOGS" | grep -E '"(GET|POST|HEAD) ' || true)

# Vérifie que des visites sont enregistrées
if [ -z "$REQUESTS" ]; then
    echo "Aucune visite enregistrée."
    exit 1
fi

# Affiche le nombre total de requêtes
echo "Nombre total de requêtes :"
echo "$REQUESTS" | wc -l

# Affiche le nombre d'erreurs 404
echo "Nombre d'erreurs 404 :"
echo "$REQUESTS" | grep -c ' 404 ' || true

# Affiche l'adresse IP la plus active
echo "IP la plus active :"
echo "$REQUESTS" | awk '{print $1}' | sort | uniq -c | sort -rn | head -1

# Affiche la page la plus demandée
echo "Page la plus demandée :"
echo "$REQUESTS" | awk -F'"' '{print $2}' | awk '{print $2}' | sort | uniq -c | sort -rn | head -1
echo "-----------------------------"
echo "Fin des statistiques."
