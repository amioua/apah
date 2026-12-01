
# SysDash - Tableau de bord système

## Présentation

SysDash est un projet réalisé dans le cadre du cours de systèmes d'exploitation.

Il permet de surveiller le système Linux, d'analyser les journaux et de réaliser un audit de sécurité.

## Fonctionnalités

1. Surveillance du système :
   - Utilisation du CPU
   - Mémoire RAM et Swap
   - Charge moyenne
   - Processus

2. Analyse des logs :
   - Adresses IP
   - Erreurs HTTP 404
   - Échecs d'authentification

3. Audit de sécurité :
   - Comptes utilisateurs
   - Permissions ouvertes à tous
   - Fichiers SUID et SGID
   - Umask

4. Informations système :
   - Nom de la machine
   - Version du noyau
   - Temps depuis le démarrage

## Exécution

Depuis le dossier principal :

```bash
chmod +x code/sysdash.sh
./code/sysdash.sh
```

Pour afficher l'aide :

```bash
./code/sysdash.sh --help
```

Pour afficher la version :

```bash
./code/sysdash.sh --version
```

## Structure

```text
apah/
├── code/
│   ├── sysdash.sh
│   └── modules/
│       ├── monitoring.sh
│       ├── logs.sh
│       ├── audit.sh
│       └── system_info.sh
├── README.md
├── rapport.pdf
└── demo.mp4
```

