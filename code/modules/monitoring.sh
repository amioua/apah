
#!/bin/bash

# Affiche l'utilisation globale du processeur.
monitoring_cpu() {
    echo "Utilisation du CPU"

    cpu1=$(awk '/^cpu / {print $2+$3+$4+$5+$6+$7+$8+$9, $5+$6}' /proc/stat)
    sleep 1
    cpu2=$(awk '/^cpu / {print $2+$3+$4+$5+$6+$7+$8+$9, $5+$6}' /proc/stat)

    total1=$(echo "$cpu1" | awk '{print $1}')
    idle1=$(echo "$cpu1" | awk '{print $2}')
    total2=$(echo "$cpu2" | awk '{print $1}')
    idle2=$(echo "$cpu2" | awk '{print $2}')

    total_diff=$((total2 - total1))
    idle_diff=$((idle2 - idle1))

    if [ "$total_diff" -gt 0 ]; then
        utilisation=$(( (total_diff - idle_diff) * 100 / total_diff ))
        echo "CPU : $utilisation %"
    else
        echo "Impossible de calculer l'utilisation du CPU"
    fi
}

# Affiche l'utilisation de la RAM et du Swap.
monitoring_memoire() {
    echo "Utilisation de la memoire"

    total_ram=$(awk '/^MemTotal:/ {print $2}' /proc/meminfo)
    disponible_ram=$(awk '/^MemAvailable:/ {print $2}' /proc/meminfo)
    utilise_ram=$((total_ram - disponible_ram))

    total_swap=$(awk '/^SwapTotal:/ {print $2}' /proc/meminfo)
    libre_swap=$(awk '/^SwapFree:/ {print $2}' /proc/meminfo)
    utilise_swap=$((total_swap - libre_swap))

    echo "RAM utilisee : $((utilise_ram / 1024)) MB"
    echo "RAM totale : $((total_ram / 1024)) MB"
    echo "Swap utilise : $((utilise_swap / 1024)) MB"
    echo "Swap total : $((total_swap / 1024)) MB"
}

# Affiche la charge moyenne du systeme.
monitoring_charge() {
    echo "Charge moyenne du systeme"
    awk '{print "1 minute :", $1, "\n5 minutes :", $2, "\n15 minutes :", $3}' /proc/loadavg
}

# Affiche le nombre de processus et les processus les plus actifs en CPU.
monitoring_processus() {
    echo "Surveillance des processus"

    nombre=$(ps -e --no-headers | wc -l)
    echo "Nombre de processus : $nombre"

    echo "Top 5 des processus utilisant le plus de CPU :"
    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 6
}

# Menu de surveillance du systeme.
monitoring() {
    while true; do
        echo
        echo "----- SURVEILLANCE DU SYSTEME -----"
        echo "1. CPU"
        echo "2. Memoire RAM et Swap"
        echo "3. Charge moyenne"
        echo "4. Processus"
        echo "0. Retour"
        read -r -p "Votre choix : " choix

        case "$choix" in
            1) monitoring_cpu; pause ;;
            2) monitoring_memoire; pause ;;
            3) monitoring_charge; pause ;;
            4) monitoring_processus; pause ;;
            0) break ;;
            *) echo "Choix invalide"; pause ;;
        esac
    done
}

