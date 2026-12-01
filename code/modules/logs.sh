
#!/bin/bash

# Recherche les adresses IP les plus presentes dans les logs Apache.
analyse_ip() {
    fichier="/var/log/apache2/access.log"

    if [ -f "$fichier" ]; then
        echo "Adresses IP les plus presentes :"
        awk '{print $1}' "$fichier" | sort | uniq -c | sort -nr | head -n 5
    else
        echo "Fichier introuvable : $fichier"
    fi
}

# Compte les erreurs HTTP 404 dans les logs Apache.
analyse_404() {
    fichier="/var/log/apache2/access.log"

    if [ -f "$fichier" ]; then
        nombre=$(awk '$9 == 404 {n++} END {print n+0}' "$fichier")
        echo "Nombre d'erreurs HTTP 404 : $nombre"
    else
        echo "Fichier introuvable : $fichier"
    fi
}

# Affiche les derniers echecs d'authentification.
analyse_connexions() {
    fichier="/var/log/auth.log"

    if [ -f "$fichier" ]; then
        echo "Derniers echecs d'authentification :"
        grep -iE "failed|failure|authentication failure" "$fichier" | tail -n 10
    else
        echo "Fichier introuvable : $fichier"
    fi
}

# Menu d'analyse des journaux.
analyse_logs() {
    while true; do
        echo
        echo "----- ANALYSE DES LOGS -----"
        echo "1. Adresses IP les plus presentes"
        echo "2. Erreurs HTTP 404"
        echo "3. Echecs d'authentification"
        echo "0. Retour"
        read -r -p "Votre choix : " choix

        case "$choix" in
            1) analyse_ip; pause ;;
            2) analyse_404; pause ;;
            3) analyse_connexions; pause ;;
            0) break ;;
            *) echo "Choix invalide"; pause ;;
        esac
    done
}

