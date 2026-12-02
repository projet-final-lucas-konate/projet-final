# Utilise PHP 8.4 avec Apache
FROM php:8.4-apache

# Copie le site dans le dossier du serveur web
COPY site/ /var/www/html/

# Le serveur web utilise le port 80
EXPOSE 80

