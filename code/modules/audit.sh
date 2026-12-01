
#!/bin/bash

# Affiche les comptes utilisateurs definis dans /etc/passwd.
audit_utilisateurs() {
    echo "Comptes utilisateurs :"
    awk -F: '{print "Utilisateur :", $1, "- UID :", $3, "- GID :", $4}' /etc/passwd
}

# Recherche les fichiers et repertoires accessibles en ecriture par tous.
audit_permissions() {
    echo "Fichiers et repertoires accessibles en ecriture par tous :"
    find / -xdev -perm -0002 -print 2>/dev/null | head -n 20
}

# Recherche les fichiers possedant les bits SUID ou SGID.
audit_suid_sgid() {
    echo "Fichiers SUID :"
    find / -xdev -type f -perm -4000 -print 2>/dev/null | head -n 20

    echo "Fichiers SGID :"
    find / -xdev -type f -perm -2000 -print 2>/dev/null | head -n 20
}

# Affiche le masque de creation des fichiers.
audit_umask() {
    echo "Masque umask actuel :"
    umask
}

# Menu de l'audit de securite.
audit_securite() {
    while true; do
        echo
        echo "----- AUDIT DE SECURITE -----"
        echo "1. Comptes utilisateurs"
        echo "2. Permissions ouvertes a tous"
        echo "3. Fichiers SUID et SGID"
        echo "4. Umask"
        echo "0. Retour"
        read -r -p "Votre choix : " choix

        case "$choix" in
            1) audit_utilisateurs; pause ;;
            2) audit_permissions; pause ;;
            3) audit_suid_sgid; pause ;;
            4) audit_umask; pause ;;
            0) break ;;
            *) echo "Choix invalide"; pause ;;
        esac
    done
}

