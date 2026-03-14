# Lab Réseau Linux Virtualisé

Mini projet personnel orienté systèmes et réseaux, réalisé pour simuler un petit environnement Linux virtualisé avec services réseau de base, tests de connectivité et supervision simple via script Bash.

## Objectif

L’objectif de ce projet est de mettre en place un mini lab réseau réaliste et documenté, afin de renforcer mes compétences en :

- administration Linux
- configuration réseau de base
- déploiement de services
- diagnostic et tests de connectivité
- automatisation de vérifications via Bash
- documentation technique

## Architecture

Le lab repose sur deux machines virtuelles Linux :

- **client** : machine utilisée pour tester l’accès réseau et les services
- **serveur** : machine hébergeant les services SSH et Web

### Exemple d’adressage IP

- Client : `192.168.56.10`
- Serveur : `192.168.56.20`
- Masque : `255.255.255.0`

Les deux machines sont placées sur le même réseau privé virtualisé.

## Services déployés

Sur la machine serveur :

- activation de **SSH**
- installation et configuration de **Nginx**
- création d’un utilisateur dédié
- vérification des droits et accès
- consultation des logs système et des logs du serveur web

## Vérifications réalisées

Depuis la machine cliente :

- test de connectivité avec `ping`
- connexion distante avec `ssh`
- test HTTP avec `curl`
- contrôle simple des services et des ports

## Script Bash de supervision

Un script Bash permet d’automatiser des vérifications simples :

- disponibilité du serveur
- accessibilité du port SSH
- réponse du serveur Web
- génération d’un fichier de log avec les résultats

## Structure du dépôt

```bash
linux-network-lab/
├── README.md
├── scripts/
│   └── check_services.sh
├── docs/
├── notes/
│   └── deploiement.md
└── check_services.log
Outils utilisés
VirtualBox

Ubuntu / Debian

Bash

SSH

Nginx

outils réseau Linux (ping, ip, ss, curl)

Exemple de commandes
Sur le serveur
bash
sudo apt update
sudo apt install nginx openssh-server netcat-openbsd curl -y
sudo systemctl enable ssh
sudo systemctl enable nginx
sudo systemctl start ssh
sudo systemctl start nginx
Vérification des services
bash
systemctl status ssh
systemctl status nginx
ss -tulpen
Depuis le client
bash
ping 192.168.56.20
ssh utilisateur@192.168.56.20
curl http://192.168.56.20

Compétences développées
Ce projet m’a permis de travailler sur :

la mise en place d’un environnement virtualisé simple

l’administration de services sous Linux

le diagnostic réseau de premier niveau

l’automatisation de contrôles en Bash

la documentation d’une architecture technique

Améliorations possibles
À terme, ce lab peut être enrichi avec :

un service DNS ou DHCP

une troisième machine

une supervision plus poussée

une segmentation réseau plus avancée

des règles de filtrage

Auteur
Walid Bouknia
Étudiant ingénieur INSA Lyon – FIMI
Recherche alternance 3 ans en télécoms, réseaux, systèmes et cybersécurité
