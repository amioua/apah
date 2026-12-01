
#!/bin/bash

# Affiche quelques informations generales sur le systeme.
informations_systeme() {
    echo "Nom de la machine : $(hostname)"
    echo "Noyau : $(uname -r)"
    echo "Temps depuis le demarrage :"
    uptime
}

# Affiche l'aide du programme.
afficher_aide() {
    echo "Sysdash - Tableau de bord systeme"
    echo
    echo "Utilisation : ./sysdash.sh [option]"
    echo
    echo "Options :"
    echo "  --help, -h       Afficher cette aide"
    echo "  --version        Afficher la version"
    echo
    echo "Sans option, le menu principal est affiche."
}

