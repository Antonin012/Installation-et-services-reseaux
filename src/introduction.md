# Introduction

L'objectif de cette SAÉ est d'installer ^[l'installation a été le but principal de la SAE 1.03 donc cet aspect sera minime ici] et de configurer un système d'exploitation serveur (Debian), ainsi que d'installer un serveur Git (Gitea)

## Spécifications de la machine

La machine virtuelle est basée sur Debian 12 (Bookworm) en version ARM64. Elle est équipée de **2 Go de RAM** et de **2 processeurs virtuels**.

![Neofetch de la machine virtuel](./assets/neofetch.png){ width=75% }

## Configuration logicielle de la machine

Il convient de préciser quelques éléments sur la configuration logicielle, car elle diffère légèrement des instructions initiales.

En raison des performances limitées de la machine hôte, il a été décidé de ne pas installer d'interface graphique, ce qui simplifie la gestion du système.

Ainsi, le système installé est une version minimale de Debian, avec uniquement un serveur SSH et un serveur web.


