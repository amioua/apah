
#!/bin/bash

VERSION="1.0"

# Attend que l'utilisateur appuie sur Entree.
pause() {
    read -r -p "Appuyez sur Entree pour continuer..."
}

# Charge les modules du programme.
DOSSIER="$(dirname "$0")"
source "$DOSSIER/modules/monitoring.sh"
source "$DOSSIER/modules/logs.sh"
source "$DOSSIER/modules/audit.sh"
source "$DOSSIER/modules/system_info.sh"

# Menu principal du programme.
menu_principal() {
    while true; do
        echo
        echo "========== SYSDASH =========="
        echo "1. Surveillance du systeme"
        echo "2. Analyse des logs"
        echo "3. Audit de securite"
        echo "4. Informations systeme"
        echo "0. Quitter"
        read -r -p "Votre choix : " choix

        case "$choix" in
            1) monitoring ;;
            2) analyse_logs ;;
            3) audit_securite ;;
            4) informations_systeme; pause ;;
            0) echo "Fermeture de Sysdash"; break ;;
            *) echo "Choix invalide"; pause ;;
        esac
    done
}

# Gere les options passees au lancement du script.
case "${1:-}" in
    --help|-h)
        afficher_aide
        exit 0
        ;;
    --version)
        echo "Sysdash version $VERSION"
        exit 0
        ;;
    "")
        ;;
    *)
        echo "Option inconnue : $1"
        afficher_aide
        exit 1
        ;;
esac

# Permet de quitter proprement avec Ctrl+C ou le signal TERM.
trap 'echo ""; echo "Arret du programme"; exit 0' INT TERM

menu_principal

