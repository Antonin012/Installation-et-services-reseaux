
Rapport Intermedaire
===

# Formation de notre équipe

> (GRP E1) Jonas Facon, Lucas Couraudon, Antonin Marouzé et Jules Neuville

## Introduction

L'objectif de cette SAÉ est d'installer et de configurer un système d'exploitation serveur (Debian), ainsi que d'installer un serveur Git (Gitea)

## Spécifications de la machine

La machine virtuelle est basée sur Debian 12 (Bookworm) en version ARM64. Elle est équipée de **2 Go de RAM** et de **2 processeurs virtuels**.

[<img src="../assets/neofetch.png" alt="Spécifications système de la machine"  width="500"/>]

## Configuration logicielle de la machine

Il convient de préciser quelques éléments sur la configuration logicielle, car elle diffère légèrement des instructions initiales.

En raison des performances limitées de la machine hôte, il a été décidé de ne pas installer d'interface graphique, ce qui simplifie la gestion du système.

Ainsi, le système installé est une version minimale de Debian, avec uniquement un serveur SSH et un serveur web.

## À propos de Debian

Debian est l'une des premières distributions Linux communautaires et l'une des plus anciennes encore activement maintenues.

L'un des principaux atouts de Debian est son large support d'architectures processeurs. Bien que ce nombre ait diminué au fil des années avec la normalisation des standards, Debian 11 *Bullseye* supporte encore **10 architectures et jeux d'instruction de processeurs** :
 - x86_64 (amd64)
 - x86 (i386)
 - ARM64
 - ARM EABI (armel)
 - ARM avec unité de calcul flottant (armhf)
 - MIPS (grand boutiste)
 - MIPS (petit boutiste)
 - MIPS 64-bit (petit boutiste)
 - Processeurs POWER-PC
 - IBM System z

### Modèles de versionnage

Debian fonctionne selon **trois modèles de distribution** : 
 - Une version "stable", suivant un modèle fixe et présentant des mises à jour de sécurité régulières. La version actuelle est la version 12.9, sortie le 11 janvier 2025, 9e patch de la version 12 "Bookworm" sortie le 10 juin 2023. Une nouvelle version sort généralement tous les deux ans.
 - Une version "testing", qui est en réalité la prochaine version majeure de Debian. Son nom de code actuel est "Trixie".
 - Une version "unstable", suivant un modèle "rolling-release" (les mises à jour des paquets sont ajoutées en temps réel aux dépôts, comme c'est le cas sur d'autres distributions telles que Fedora Rawhide ou Arch Linux). Son nom de code est toujours "Sid".

*([Debian Wiki](https://www.debian.org/releases/))*

Le cycle de vie d'une version Debian suit plusieurs étapes après sa publication : 
 - Un support officiel de 3 ans, pendant lesquels des mises à jour de sécurité sont effectuées normalement.
 - Un support long terme de 2 ans, avec des mises à jour régulières. Ce support n'est pas directement géré par les équipes Debian, mais par des bénévoles et des sociétés indépendantes.
 - Un support long terme étendu de 5 ans, disponible moyennant une rémunération pour les développeurs. Ce type de support est souvent utilisé par les entreprises qui attendent des mises à jour pour leur infrastructure informatique.

*([Debian Wiki](https://wiki.debian.org/fr/LTS))*

Cela signifie que **l'équipe Debian gère au moins trois versions simultanément**. Actuellement, les versions Bullseye, Bookworm et Trixie (la suivante) sont maintenues.

### Noms de code des versions

Chaque version de Debian est nommée d'après des personnages du film *Toy Story*. *([Debian Wiki](https://wiki.debian.org/DebianReleases#Codenames))*

Historiquement, la première version de Debian était **Buzz** *(l'astronaute, vers l'infini et au-delà)*. Elle est sortie le 17 juin 1996 sous le numéro 1.1. *([Debian Wiki](https://wiki.debian.org/fr/DebianBuzz))*

À ce jour, le dernier nom de code officiellement annoncé est **Duke** *(le motard)*. Sa date de sortie n'a pas encore été annoncée, et il n'est même pas encore en production. Il a été annoncé le **22 janvier 2025** et correspondra à la version **15** de Debian. *([Debian Wiki](https://wiki.debian.org/fr/DebianDuke))*

##  - Préparation d'une machine virtuelle Debian

###  - préparation de la machine virtuelle

1. Que signifie “64-bit” dans “Debian 64-bit” ?
   Il signifie que l'architecture de ce Debian utilise 64 bits/8 octets 
   *([Umvie](https://umvie.com/difference-entre-34-bits-et-64-bits-tout-ce-que-vous-devez-savoir/))*
   

2. Quelle est la configuration réseau utilisée par défaut ?
   NAT

![Mode d'accés réseau]( ../assets/ModeD'accés.png)

3. Quel est le nom du fichier XML contenant la configuration de votre machine ?
   "sae203.vbox-prev"

4. Sauriez-vous le modifier directement ce fichier de configuration pour mettre 2 processeurs à votre machine ?
   
   On peut le modifier dans le fichier config.xml, il suffit alors de modifier le nombre de processeurs.

###  - Installation de l'OS

1. Qu’est-ce qu’un fichier iso bootable ?

   c'est un fichier qui contient l'image d'un système d'exploitation servant a installer ledit système sur une partition vide *([Ionos_DigitalGuide](https://www.ionos.fr/digitalguide/serveur/know-how/quest-ce-quun-fichier-iso/))*

2. Qu’est-ce que MATE ? GNOME ?

   Ce sont des environnement de bureaux graphique

3. Qu’est-ce qu’un serveur web ?

   un serveur web est une machine qui stocke,traite et délivre des site internet aux différents utilisateur d'internet.

4. Qu’est-ce qu’un serveur ssh ?

   Un serveur SSH "Secure Shell Server" est un programme utilie pour les personne qui veulent se conecter a une machine a distance en étant sécurisé grace au protocol ssh

5. Qu’est-ce qu’un serveur mandataire ?

   Un serveur mandataire (ou serveur Proxy) est ce qui sert d’intermédiaire entre un serveur web et notre ordinateur, il s'y connecte en utilisant sa propre adresse IP protégeant la notre. De plus il s'occupe de faire du tri dans les demande d'accès a notre ordinateur éliminant les demandes douteuse et les menaces potentiel
   *([Futura-Sciences](https://www.futura-sciences.com/tech/definitions/internet-proxy-488/))*

## - Préparation du système

### - Accès sudo pour *user*

1. Ajouter User a sudo

   `usermod -aG sudo`
   
2. Comment peux-ton savoir à quels groupes appartient l’utilisateur user ?

   `grep "user" /etc/group`

### - Installation des suppléments invités

1. Quel est la version du noyau Linux utilisé par votre VM ? N’oubliez pas, comme pour toutes les questions, de justifier votre réponse. ?

   La commande `uname -r` est standard dans les systèmes Linux pour afficher la version du noyau. Elle fournit des informations précises sur la version et le type de noyau utilisé par le système.
   
2. À quoi servent les suppléments invités ? Donner 2 principales raisons de les installer.

   Les **suppléments invités** sont un ensemble de pilotes et d’utilitaires fournis par des logiciels de virtualisation comme **VirtualBox**. Ils sont installés dans le système d'exploitation invité pour améliorer l’intégration entre la machine virtuelle et le système hôte.

   Voici deux raisons principales pour les installer :
   1. **Amélioration de la performance et de l'intégration graphique** : Les suppléments invités permettent d’améliorer la résolution de l'écran de la VM, d’activer le mode plein écran, et d’offrir une meilleure gestion des graphiques. Par exemple, la machine virtuelle peut s'adapter automatiquement à la taille de la fenêtre de la VM, ce qui n'est pas possible sans les suppléments.
   
   2. **Partage de dossiers entre l'hôte et l'invité** : Les suppléments invités permettent de créer un répertoire partagé entre l’hôte et la VM, facilitant ainsi l’échange de fichiers. Cela permet un accès facile aux fichiers de l'hôte à partir de la machine virtuelle, ce qui est très utile pour le transfert de données sans passer par un réseau externe.

3. À quoi sert la commande mount (dans notre cas de figure et dans le cas général) ?
   - Dans notre cas de figure:

     Dans une machine virtuelle, la commande `mount` peut être utilisée pour monter des répertoires ou des disques externes (comme les dossiers partagés entre la machine hôte et la machine virtuelle). Par exemple, après avoir installé les suppléments invités, nous pouvons utiliser la commande `mount` pour rendre un dossier partagé accessible depuis le système d'exploitation invité.

   - Dans le cas général:

     La commande `mount` est utilisée pour attacher un système de fichiers à un répertoire spécifique dans l’arborescence du système Linux. Cela permet de rendre accessible un disque dur, une clé USB, un partage réseau ou toute autre ressource de stockage dans le système de fichiers.

## - À propos de la distribution Debian

### - Quelques Questions

1. Qu’est-ce que le Projet Debian ? D’où vient le nom Debian ?

   Le projet debian est un groupe mondiale de bénévole qui s'assemblent pour proposer un systéme d'exploitation libre et proposer des logiciel libre de droit  
   Le nom tire son origine des prénoms du créateur de Debian, Ian Murdock, et de son épouse, Debra.

2. Il existe 3 durées de prise en charge (support) de ces versions : la durée minimale, la durée en support long terme (LTS) et la durée en support long terme étendue (ELTS). Quelle sont les durées de ces prises en charge ? **Durée minimale** (pour les versions stables) :

   - **Durée minimale** (pour les versions stables) :   **5 ans** de mises à jour de sécurité et de correction de bugs critiques.

   - **Durée en support Long Terme (LTS)** :            **2 ans** supplémentaires après la fin du support standard. Cela prolonge la durée totale de support à 7 ans pour les versions stables.

   - **Durée en support Long Terme Étendu (ELTS)** :    Le support ELTS permet d'ajouter **2 à 3 ans** supplémentaires, offrant ainsi un total de **10 ans** de support.

3. Pendant combien de temps les mises à jour de sécurité seront-elles fournies ?
   Debian assure des mise a jour pendant 5 ans après la sortie d'une version stable

4. Combien de version au minimum sont activement maintenues par Debian ? Donnez leur nom générique (= les types de distribution).
   1. Stable (actuelle) :        version principale avec mises à jour de sécurité et correctifs.
   2. Oldstable (précédente) :   encore maintenue pendant la phase LTS (Long Term Support).
   3. Testing :                  la prochaine version en préparation, qui reçoit des mises à jour régulières avant de devenir la nouvelle stable.

   En plus de ces trois, Debian peut aussi maintenir :
   - Unstable (Sid) :      toujours en développement, utilisée par les contributeurs et testeurs.
   - ELTS (Extended LTS) : pour certaines anciennes versions, sous un programme financé

5. Chaque distribution majeur possède un nom de code différent. Par exemple, la version majeur actuelle (Debian 12) se nomme bookworm. D’où viennent les noms de code données aux distributions ?

   Les noms de code des versions de Debian proviennent des personnages du film d'animation Toy Story .

6. L’un des atouts de Debian fut le nombre d’architecture (~ processeurs) officiellement prises en charge. Combien et lesquelles sont prises en charge par la version Bullseye ?

   Debian Bullseye prend en charge 9 architectures:
   - amd64
   - i386
   - arm64
   - armel
   - armhf
   - mips64el
   - mipsel
   - ppc64el
   - s390x

7. Première version avec un nom de code
   - Quelle a était le premier nom de code utilisé ?

     nom de code : Debian1.1 avec comme nom Buzz
   
   - Quand a-t-il été annoncé ?

     annoncé le 17 juin 1996 ...
   
   - Quelle était le numéro de version de cette distribution ?

     la 1er version était Debian0.01

8. Dernière nom de code attribué
   - Quel est le dernier nom de code annoncée à ce jour ?

     Dernier nom de code: Trixie qui correspond a Debian 13

   - Quand a-t-il été annoncé ?

     Annoncé le 14 août 2021

   - Quelle est la version de cette distribution ?

     cette version est debian qui va être publier en 2025

# Étude applications clientes

##  Les interfaces graphiques pour Git

   1. *Preliminaire* 
   - Qu’est-ce que le logiciel gitk ? Comment se lance-t-il ?

      Gitk est un navigateur de dépôt graphique, le premier de son genre. Il permet d'explorer et de visualiser l'historique d'un dépôt.

      Pour le lancer il suffit de taper cette commande en étant dans le dépot git souhaitait : `gitk`
      
      ![Interface principale Gitk](assets/gitk.png){width=300 height=200}
   
   - Qu’est-ce que le logiciel git-gui ? Comment se lance-t-il ?

      Git-gui permet d'apporter des modifications en effectuant de nouveaux commits, en modifiant les commits existants, en créant des brancheset en effectuant des fusions locales. Contrairement à gitk, l'interface utilisateur de git se concentre sur la génération de commits et l'annotation de fichiers uniques et n'affiche pas l'historique du projet.

      Pour le lancer il suffit de taper cette commande en étant dans le dépot git souhaitait : `git gui`
      
      ![Interface principale GitGui](assets/GitGui.png){width=300 height=200}

   2. *Comparons*

      Comparons avec un autre logiciel nous allons ici utiliser ungit.

   - Pourquoi avez-vous choisi ce logiciel ?

      J'ai choisi Ungit pour son interface en schéma qui est clair et facile à comprendre cela permet une meilleur visualitation.
      
      ![Interface principale Ungit](assets/Ungit.png){width=300 height=200}
      
   - Comment l’avez vous installé ?

      Pour pouvoir l'installer il à fallut lire la documentation qui explique l'instalattion. Ungit utilisé npm (Node Package Manager) pour l'installer, c'est un gestionnaire de paquets pour Javascripts, nous avons donc du l'installer sur notre machine virtuelle rien de plus simple `sudo apt install nodejs npm -y` puis on pouvait télécharger Ungit avec cette commande `npm install -g ungit`.

   - Comparer-le aux outils inclus avec git (et installé précédemment) ainsi qu’avec ce qui serait fait en ligne de commande pure

## Ungit vs Outils Inclus avec Git

   | Critère         | Ungit | Git GUI / Gitk |
   |----------------|-------|---------------|
   | **Installation** | Nécessite Node.js et une installation séparée | Inclus avec Git (Git for Windows) |
   | **Interface** | Interface web interactive et intuitive | Interface plus basique et vieillissante |
   | **Visualisation des commits** | Vue claire et dynamique des branches et des commits | Vue plus statique et limitée dans Gitk |
   | **Gestion des branches** | Glisser-déposer et options interactives | Menu classique avec boutons (Git GUI) |
   | **Facilité d'utilisation** | Très accessible pour les débutants | Moins ergonomique, parfois confus |
   | **Personnalisation** | Plus flexible (exécutable sur un navigateur) | Peu personnalisable |



## Ungit vs Ligne de Commande Git

   | Critère         | Ungit | Ligne de Commande Git |
   |----------------|-------|----------------------|
   | **Simplicité** | Très intuitif, visuel | Peut être difficile pour les débutants |
   | **Contrôle** | Fonctionnalités de base bien couvertes | Contrôle total sur toutes les options Git |
   | **Rapidité** | Actions rapides via l’interface | Plus rapide pour les habitués du terminal |
   | **Dépendances** | Nécessite Node.js et un navigateur | Pas de dépendance supplémentaire |
   | **Automation** | Limité à ce que l’interface propose | Scripts et automatisations avancées possibles |
   | **Apprentissage** | Facile à prendre en main | Nécessite d'apprendre les commandes |


#  Installation de Gitea

##  À propos de Gitea

s Git (privée/publique)

   2. À quels logiciels bien connus dans ce domaine peut-on le comparer (en citer au moins 2) ?
   - On peut comparer Gitea à GitHub où GitLab

   3. Qu’est-ce qu’un fork (dans le domaine du développement logiciel bien entendu) 
   - Un fork peut-être traduit par bifurcation c'est la reprise d'un code source d'un logiciel open source pour en recrée un autre

   4. De quel logiciel Gitea est-il le fork ? Ce logiciel existe-t-il encore ?
   - Le logiciel Gitea est un fork de Gogs un autre logiciel de gestion de dépôts

##  Mise à jour du binaire du service Gitea

   1. Donnez la version que vous avez installé et la commande permettant d’obtenir cette version ?

   - La version de gitea utilisé est 1.23.4 retrouvé a l'aide de la commande :

      `gitea --version`

   2. Comment faire pour mettre à jour le binaire de votre service sans devoir tout reconfigurer ? 

## Retours de Monsieur
   - &#9744; redimensionner en markdown les images 
   - &#9744; modifier le makefile et le readme pour l'installation de pandoc
   - &#9744; numauto pour les titres 
   - &#9744; plusieur fichier fusionner par pandoc plutot qu'un seul
   - &#9745; affichage des liens UNIFORMES
   - &#9744; ajouter des foot notes
   - &#9745; citation de commandes
