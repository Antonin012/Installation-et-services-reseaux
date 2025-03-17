
# Étude applications clientes

##  Les interfaces graphiques pour Git

   1. *Preliminaire* 
   - Qu’est-ce que le logiciel gitk ? Comment se lance-t-il ?

      Gitk est un navigateur de dépôt graphique, le premier de son genre. Il permet d'explorer et de visualiser l'historique d'un dépôt.

      Pour le lancer il suffit de taper cette commande en étant dans le dépot git souhaitait : `gitk`
      
      ![Interface principale Gitk](assets/gitk.png){width=75% }
   
   - Qu’est-ce que le logiciel git-gui ? Comment se lance-t-il ?

      Git-gui permet d'apporter des modifications en effectuant de nouveaux commits, en modifiant les commits existants, en créant des brancheset en effectuant des fusions locales. Contrairement à gitk, l'interface utilisateur de git se concentre sur la génération de commits et l'annotation de fichiers uniques et n'affiche pas l'historique du projet.

      Pour le lancer il suffit de taper cette commande en étant dans le dépot git souhaitait : `git gui`
      
      ![Interface principale GitGui](assets/GitGui.png){width=75%}

   2. *Comparons*

      Comparons avec un autre logiciel nous allons ici utiliser ungit.

   - Pourquoi avez-vous choisi ce logiciel ?

      J'ai choisi Ungit pour son interface en schéma qui est clair et facile à comprendre cela permet une meilleur visualitation.
      
      ![Interface principale Ungit](assets/Ungit.png){ width=75% }
      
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
{width=300 height=200}

##  À propos de Gitea

 Git (privée/publique)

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

   - Il suffit d'installer la derniére version du binaire puis de la remplacer par la nôtre, pour ce faire utiliser ces commandes :

        `wget -O gitea https://dl.gitea.io/gitea/VERSION/gitea-linux-amd64`
        `chmod +x gitea`
        `sudo systemctl stop gitea`
        `sudo mv gitea /usr/local/bin/gitea`
        `sudo systemctl start gitea`

---
© 2025 - Rapport installation service réseaux