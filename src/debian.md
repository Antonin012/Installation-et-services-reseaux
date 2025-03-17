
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

*([Debian Wiki](https://wiki.debian.org/fr/LTS))* ^[Cela signifie que **l'équipe Debian gère au moins trois versions simultanément**. Actuellement, les versions Bullseye, Bookworm et Trixie (la suivante) sont maintenues.]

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

![Mode d'accés réseau]( ./assets/ModeD'accés.png){width=90%}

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

     annoncé le 17 juin 1996
   
   - Quelle était le numéro de version de cette distribution ?

     la 1er version était Debian0.01

8. Dernière nom de code attribué
   - Quel est le dernier nom de code annoncée à ce jour ?

     Dernier nom de code: Trixie qui correspond a Debian 13

   - Quand a-t-il été annoncé ?

     Annoncé le 14 août 2021

   - Quelle est la version de cette distribution ?

     cette version est debian qui va être publier en 2025
