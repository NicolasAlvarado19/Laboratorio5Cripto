FROM ubuntu:20.10

# Actualizar repositorios a old-releases
RUN sed -i -re 's/([a-z]{2}\.)?archive.ubuntu.com|security.ubuntu.com/old-releases.ubuntu.com/g' /etc/apt/sources.list

# Instalar cliente SSH y herramientas
RUN apt-get update && apt-get install -y \
    openssh-client \
    iputils-ping \
    net-tools \
    tcpdump \
    vim \
    && rm -rf /var/lib/apt/lists/*

CMD ["/bin/bash"]