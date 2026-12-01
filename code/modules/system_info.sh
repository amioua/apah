
#!/bin/bash

# Affiche quelques informations generales sur le systeme.
informations_systeme() {
    echo "Nom de la machine : $(hostname)"
    echo "Noyau : $(uname -r)"
    echo "Temps depuis le demarrage :"
    uptime
}

# Affiche les instructions d'utilisation du programme.
afficher_aide() {
    echo "========== AIDE SYSDASH =========="
    echo
    echo "1. Lancement du programme :"
    echo "   ./code/sysdash.sh"
    echo "   Cette commande affiche le menu principal."
    echo
    echo "2. Surveillance du systeme :"
    echo "   Choisir 1 dans le menu principal."
    echo "   - 1 : Afficher l'utilisation du CPU."
    echo "   - 2 : Afficher la RAM et le Swap."
    echo "   - 3 : Afficher la charge moyenne."
    echo "   - 4 : Afficher les processus."
    echo
    echo "3. Analyse des logs :"
    echo "   Choisir 2 dans le menu principal."
    echo "   - 1 : Afficher les adresses IP les plus presentes."
    echo "   - 2 : Compter les erreurs HTTP 404."
    echo "   - 3 : Afficher les echecs d'authentification."
    echo
    echo "4. Audit de securite :"
    echo "   Choisir 3 dans le menu principal."
    echo "   - 1 : Afficher les comptes utilisateurs."
    echo "   - 2 : Rechercher les permissions ouvertes a tous."
    echo "   - 3 : Rechercher les fichiers SUID et SGID."
    echo "   - 4 : Afficher le masque umask."
    echo
    echo "5. Informations systeme :"
    echo "   Choisir 4 dans le menu principal."
    echo
    echo "6. Quitter le programme :"
    echo "   Choisir 0 dans le menu principal."
    echo
    echo "7. Options disponibles :"
    echo "   --help ou -h : Afficher cette aide."
    echo "   --version    : Afficher la version."
    echo
    echo "Remarque : Certaines analyses necessitent des fichiers"
    echo "de logs presents sur le systeme."
}

