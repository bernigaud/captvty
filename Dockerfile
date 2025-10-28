FROM ubuntu:22.04
MAINTAINER Stephane Bernigaud

# Éviter les prompts interactifs
ENV DEBIAN_FRONTEND=noninteractive

# Installer Mono et les dépendances
RUN apt-get update && apt-get install -y \
    mono-complete \
    libgtk-3-0 \
    libgtk-3-dev \
    xvfb \
    curl \
    ca-certificates \
    && rm -rf /var/lib/apt/lists/*

# Télécharger et installer Captvty
RUN curl -k https://v3.captvty.fr/linux -o /tmp/captvty.html
RUN curl -k http:$(grep dl\ tar /tmp/captvty.html | cut -d= -f3 | cut -d\" -f2) -o /tmp/captvty.tar.gz
RUN mkdir -p /opt/captvty && \
    tar xvfz /tmp/captvty.tar.gz -C /opt/captvty

# Nettoyer les fichiers temporaires
RUN rm -f /tmp/captvty.html /tmp/captvty.tar.gz

WORKDIR /opt/captvty

# Lancer Captvty avec xvfb (mode headless)
CMD ["xvfb-run", "-a", "mono", "Captvty.exe"]
