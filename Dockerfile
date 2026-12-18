FROM wordpress:php8.3-apache

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/ \
    && apt-get clean

LABEL maintainer="Etudiant EPSI"
LABEL description="Image WordPress personnalisee pour le TP Docker"
