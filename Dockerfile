FROM ubuntu:22.04
MAINTAINER Stephane Bernigaud

# Éviter les prompts interactifs
ENV DEBIAN_FRONTEND=noninteractive

# Installer Mono, les dépendances graphiques, VNC et noVNC
RUN apt-get update && apt-get install -y \
    mono-complete \
    libgtk-3-0 \
    libgtk-3-dev \
    xvfb \
    x11vnc \
    fluxbox \
    curl \
    ca-certificates \
    supervisor \
    net-tools \
    novnc \
    python3 \
    websockify \
    && rm -rf /var/lib/apt/lists/*

# Télécharger et installer Captvty
RUN curl -k https://v3.captvty.fr/linux -o /tmp/captvty.html
RUN curl -k http:$(grep dl\ tar /tmp/captvty.html | cut -d= -f3 | cut -d\" -f2) -o /tmp/captvty.tar.gz
RUN mkdir -p /opt/captvty && \
    tar xvfz /tmp/captvty.tar.gz -C /opt/captvty

# Nettoyer les fichiers temporaires
RUN rm -f /tmp/captvty.html /tmp/captvty.tar.gz

WORKDIR /opt/captvty

# Créer le mot de passe VNC
RUN mkdir -p ~/.vnc && x11vnc -storepasswd captvty ~/.vnc/passwd

# Créer un lien symbolique pour noVNC
RUN ln -s /usr/share/novnc /opt/novnc

# Configuration Supervisor
RUN mkdir -p /var/log/supervisor
COPY supervisord.conf /etc/supervisor/conf.d/supervisord.conf

RUN mkdir -p /root/Documents/Captvty_Videos

EXPOSE 4703 4903

CMD ["/usr/bin/supervisord", "-c", "/etc/supervisor/conf.d/supervisord.conf"]
