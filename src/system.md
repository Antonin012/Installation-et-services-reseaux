
# - Préparation du système

## - Accès sudo pour *user*

1. Ajouter User a sudo

   `usermod -aG sudo`
   
2. Comment peux-ton savoir à quels groupes appartient l’utilisateur user ?

   `grep "user" /etc/group`

## - Installation des suppléments invités

1. Quel est la version du noyau Linux utilisé par votre VM ? N’oubliez pas, comme pour toutes les questions, de justifier votre réponse. ?

   6.1.0-31-amd64 ^[La commande `uname -r` est standard dans les systèmes Linux pour afficher la version du noyau. Elle fournit des informations précises sur la version et le type de noyau utilisé par le système]
   
2. À quoi servent les suppléments invités ? Donner 2 principales raisons de les installer.^[Les **suppléments invités** sont un ensemble de pilotes et d’utilitaires fournis par des logiciels de virtualisation comme **VirtualBox**. Ils sont installés dans le système d'exploitation invité pour améliorer l’intégration entre la machine virtuelle et le système hôte.]
     
   1. **Amélioration de la performance et de l'intégration graphique** : Les suppléments invités permettent d’améliorer la résolution de l'écran de la VM, d’activer le mode plein écran, et d’offrir une meilleure gestion des graphiques. Par exemple, la machine virtuelle peut s'adapter automatiquement à la taille de la fenêtre de la VM, ce qui n'est pas possible sans les suppléments.
   
   2. **Partage de dossiers entre l'hôte et l'invité** : Les suppléments invités permettent de créer un répertoire partagé entre l’hôte et la VM, facilitant ainsi l’échange de fichiers. Cela permet un accès facile aux fichiers de l'hôte à partir de la machine virtuelle, ce qui est très utile pour le transfert de données sans passer par un réseau externe. 

3. À quoi sert la commande mount (dans notre cas de figure et dans le cas général) ?
   - Dans notre cas de figure:

     Dans une machine virtuelle, la commande `mount` peut être utilisée pour monter des répertoires ou des disques externes (comme les dossiers partagés entre la machine hôte et la machine virtuelle). Par exemple, après avoir installé les suppléments invités, nous pouvons utiliser la commande `mount` pour rendre un dossier partagé accessible depuis le système d'exploitation invité.

   - Dans le cas général:

     La commande `mount` est utilisée pour attacher un système de fichiers à un répertoire spécifique dans l’arborescence du système Linux. Cela permet de rendre accessible un disque dur, une clé USB, un partage réseau ou toute autre ressource de stockage dans le système de fichiers.
