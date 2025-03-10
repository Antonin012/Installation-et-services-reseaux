SAÉ S2.03
====

> Développé par Jonas Facon, Lucas Couraudon, Antonin Marouzé et Jules Neuville
> Contacts : 
> - jonas.facon.etu@univ-lille.fr
> - lucas.couraudon.etu@univ-lille.fr
> - antonin.marouze.etu@univ-lille.fr
> - jules.neuville.etu@univ-lille.fr

# Présentation 
Cette SAÉ a pour objectif l'installation d'un système d'exploitation serveur (Debian), la configuration de celle-ci, ainsi que l'installation d'un serveur Git (Gitea).

# Génération de la documentation

## En utilisant Make

Si vous possédez Make, il suffit d'éxecuter la commande suivante : 
```bash
make all
```

Ceci génèrera l'ensemble des fichiers de sortie, aux formats `pdf` et `html`.  

Vous pouvez toutefois générer un fichier spécifique en utilisant une de ces deux commandes :
```bash
# Générer un fichier PDF
make pdf

# Générer un fichier HTML
make html
```

## Manuellement 

Voici les commandes à effectuer pour la génération des rapports.  

Compiler au format HTML :
```bash
pandoc --defaults=config.yaml -o dist/rapport.html
```

Compiler au format PDF :
```bash
pandoc --defaults=config.yaml -o dist/rapport.html --self-contained --standalone
```

